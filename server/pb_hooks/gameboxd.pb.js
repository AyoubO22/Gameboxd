/// <reference path="../pb_data/types.d.ts" />
// Gameboxd server logic: the routes the app calls besides the plain collection API,
// and the checks the old Postgres triggers made.

// ── Accounts ─────────────────────────────────────────────────────────────────

// Is a pseudo free? Callable before sign-up.
routerAdd("GET", "/api/gameboxd/username-available", (e) => {
  const lib = require(`${__hooks}/lib.js`);
  const name = String(e.requestInfo().query.name || "").toLowerCase();
  if (!/^[a-z0-9_]{3,20}$/.test(name) || lib.isReservedName(name) || lib.isOffensiveName(name)) return e.json(200, { available: false });
  let taken = true;
  try {
    $app.findFirstRecordByFilter("users", "username = {:name}", { name });
  } catch (_) {
    taken = false;
  }
  return e.json(200, { available: !taken });
});

// Whose token is this? Asked by the recommendations server (kwestd-backend) before it opens a session.
routerAdd("GET", "/api/gameboxd/me", (e) => e.json(200, { id: e.auth.id, username: e.auth.get("username") }), $apis.requireAuth("users"));

onRecordCreateRequest((e) => {
  const lib = require(`${__hooks}/lib.js`);
  const username = String(e.record.get("username") || "").toLowerCase();
  e.record.set("username", username);
  e.record.set("is_public", true); // new profiles are public, as before
  if (lib.isReservedName(username) || lib.isReservedName(e.record.get("display_name"))) {
    throw new BadRequestError("reserved name");
  }
  lib.checkProfileWords(e.record);
  e.next();
}, "users");

onRecordUpdateRequest((e) => {
  const lib = require(`${__hooks}/lib.js`);
  const before = e.record.original();
  for (const field of ["username", "display_name"]) {
    const value = e.record.get(field);
    if (value !== before.get(field) && lib.isReservedName(value)) throw new BadRequestError("reserved name");
  }
  lib.checkProfileWords(e.record);
  e.next();
}, "users");

// A private profile keeps its Steam account to itself: other players get the profile
// (pseudo, name, avatar) without the Steam id.
onRecordEnrich((e) => {
  const viewer = e.requestInfo && e.requestInfo.auth;
  const isOwner = viewer && viewer.id === e.record.id;
  const isAdmin = viewer && viewer.isSuperuser();
  if (!e.record.getBool("is_public") && !isOwner && !isAdmin) e.record.hide("steam_id");
  e.next();
}, "users");

// Can the server send e-mail? Without a mail server (Settings › Mail settings in the
// admin console) a password reset link would never arrive, and the app says so.
routerAdd("GET", "/api/gameboxd/mail-enabled", (e) => {
  return e.json(200, { enabled: $app.settings().smtp.enabled === true });
});

// ── Flood limits: one account can't bury everyone's feed ─────────────────────

onRecordCreateRequest((e) => {
  const lib = require(`${__hooks}/lib.js`);
  lib.limitPerHour("activities", "user_id", e.record.get("user_id"), 60);
  // Shared without its text rather than refused: the review stays whole on the phone.
  if (lib.isOffensive(e.record.get("review"))) e.record.set("review", "");
  e.next();
}, "activities");

onRecordCreateRequest((e) => {
  const lib = require(`${__hooks}/lib.js`);
  lib.limitPerHour("follows", "follower_id", e.record.get("follower_id"), 100);
  e.next();
}, "follows");

onRecordCreateRequest((e) => {
  const lib = require(`${__hooks}/lib.js`);
  lib.limitPerHour("likes", "user_id", e.record.get("user_id"), 300);
  e.next();
}, "likes");

onRecordCreateRequest((e) => {
  const lib = require(`${__hooks}/lib.js`);
  lib.limitPerHour("comments", "user_id", e.record.get("user_id"), 60);
  e.record.set("text", String(e.record.get("text") || "").trim());
  if (lib.isOffensive(e.record.get("text"))) throw new BadRequestError("offensive words");
  e.next();
}, "comments");

// ── Likes, comments, blocking, reports ───────────────────────────────────────

// Each activity comes with its number of likes and comments, and whether you like it.
// Players you blocked, or who blocked you, don't count: you can't see them either.
onRecordEnrich((e) => {
  const me = e.requestInfo && e.requestInfo.auth ? e.requestInfo.auth.id : "";
  const count = (collection, extra) => $app.countRecords(collection, $dbx.exp(
    "activity_id = {:a} AND user_id NOT IN (SELECT blocked_id FROM blocks WHERE blocker_id = {:me})"
      + " AND user_id NOT IN (SELECT blocker_id FROM blocks WHERE blocked_id = {:me})" + (extra || ""),
    { a: e.record.id, me }));
  e.record.withCustomData(true);
  e.record.set("likes", count("likes"));
  e.record.set("liked", count("likes", " AND user_id = {:me}") > 0);
  e.record.set("comments", count("comments"));
  e.next();
}, "activities");

// Blocking someone also ends the follows between the two players.
onRecordAfterCreateSuccess((e) => {
  const pair = { a: e.record.get("blocker_id"), b: e.record.get("blocked_id") };
  const follows = $app.findRecordsByFilter("follows",
    "(follower_id = {:a} && followee_id = {:b}) || (follower_id = {:b} && followee_id = {:a})", "", 0, 0, pair);
  for (const follow of follows) $app.delete(follow);
  e.next();
}, "blocks");

// The server copies what was reported, so deleting it afterwards doesn't hide it, and
// nobody can report words that were never written.
onRecordCreateRequest((e) => {
  const lib = require(`${__hooks}/lib.js`);
  lib.limitPerHour("reports", "reporter_id", e.record.get("reporter_id"), 30);
  const collections = { player: "users", activity: "activities", comment: "comments" };
  const kind = e.record.get("kind");
  if (!collections[kind]) throw new BadRequestError("bad request");
  let target, player;
  try {
    target = $app.findRecordById(collections[kind], e.record.get("target_id"));
    player = kind === "player" ? target : $app.findRecordById("users", target.get("user_id"));
  } catch (_) {
    throw new NotFoundError("nothing to report");
  }
  e.record.set("player", player.get("username"));
  e.record.set("content", {
    player: () => [target.get("display_name"), target.get("bio")].filter(Boolean).join("\n"),
    activity: () => [target.get("game_title"), target.get("review")].filter(Boolean).join("\n"),
    comment: () => target.get("text"),
  }[kind]());
  e.record.set("handled", false);
  e.next();
}, "reports");

// ── Library mirror: upsert by game, remove, or clear, in one call ────────────
// { upsert: [library game], remove: [game id], removeAll: bool }

routerAdd("POST", "/api/gameboxd/library", (e) => {
  const lib = require(`${__hooks}/lib.js`);
  const me = e.auth.id;
  const body = e.requestInfo().body || {};
  const upsert = Array.isArray(body.upsert) ? body.upsert : [];
  const remove = Array.isArray(body.remove) ? body.remove.map(String) : [];
  if (upsert.length > 500 || remove.length > 10000) throw new BadRequestError("too many games");

  $app.runInTransaction((tx) => {
    const find = (gameId) => {
      try {
        return tx.findFirstRecordByFilter("library_games", "user_id = {:me} && game_id = {:g}", { me, g: gameId });
      } catch (_) {
        return null;
      }
    };
    if (body.removeAll === true) {
      for (const r of tx.findRecordsByFilter("library_games", "user_id = {:me}", "", 0, 0, { me })) tx.delete(r);
    }
    for (const gameId of remove) {
      const r = find(gameId.toLowerCase());
      if (r) tx.delete(r);
    }
    const collection = tx.findCollectionByNameOrId("library_games");
    let count = tx.countRecords("library_games", $dbx.hashExp({ user_id: me }));
    for (const game of upsert) {
      const gameId = String(game.game_id || "").toLowerCase();
      let record = find(gameId);
      if (!record) {
        if (++count > lib.LIBRARY_QUOTA) throw new TooManyRequestsError("rate limit: library too large");
        record = new Record(collection);
        record.set("user_id", me);
        record.set("game_id", gameId);
      }
      for (const field of lib.LIBRARY_FIELDS) record.set(field, game[field] === undefined ? null : game[field]);
      if (lib.isOffensive(record.get("review"))) record.set("review", "");
      tx.save(record);
    }
  });
  return e.noContent(204);
}, $apis.requireAuth("users"));

// ── IGDB proxy: box art and characters ───────────────────────────────────────

routerAdd("POST", "/api/gameboxd/igdb", (e) => {
  const lib = require(`${__hooks}/lib.js`);
  if (!lib.env("IGDB_CLIENT_ID") || !lib.env("IGDB_CLIENT_SECRET")) return e.json(503, { error: "not configured" });
  const body = e.requestInfo().body || {};
  if (!["games", "characters"].includes(body.endpoint) || typeof body.query !== "string" || body.query.length > 1000) {
    return e.json(400, { error: "bad request" });
  }
  try {
    const res = lib.igdb(body.endpoint, body.query);
    if (res.statusCode === 200) return e.json(200, res.json);
    return e.json(res.statusCode === 429 ? 429 : 502, { error: "igdb" });
  } catch (_) {
    return e.json(502, { error: "upstream" });
  }
});

// ── Steam Web API proxy ──────────────────────────────────────────────────────

routerAdd("POST", "/api/gameboxd/steam", (e) => {
  const lib = require(`${__hooks}/lib.js`);
  if (!lib.env("STEAM_API_KEY")) return e.json(503, { error: "not configured" });
  const url = lib.steamURL(e.requestInfo().body || {});
  if (!url) return e.json(400, { error: "bad request" });
  try {
    const res = $http.send({ url, timeout: 30 });
    // Keep the statuses the app tells apart (private profile, rate limit).
    if (res.statusCode === 200) return e.json(200, res.json);
    return e.json([403, 429].includes(res.statusCode) ? res.statusCode : 502, { error: "steam" });
  } catch (_) {
    return e.json(502, { error: "upstream" });
  }
});

// ── Steam sign-in: 1. the app asks for Steam's page, 2. Steam sends the browser back ──

routerAdd("POST", "/api/gameboxd/steam-link", (e) => {
  const lib = require(`${__hooks}/lib.js`);
  if (!lib.env("STEAM_LINK_SECRET")) return e.json(503, { error: "not configured" });
  return e.json(200, { url: lib.steamLoginURL(e, lib.makeState(e.auth.id)) });
}, $apis.requireAuth("users"));

routerAdd("GET", "/api/gameboxd/steam-link", (e) => {
  const lib = require(`${__hooks}/lib.js`);
  const params = lib.parseQuery(e.request.url.rawQuery);
  const state = params.state;
  const userId = lib.readState(state);
  if (!userId) return lib.backToApp(e, "expired");
  let steamId = null;
  try {
    steamId = lib.verifiedSteamId(e, params, state);
  } catch (_) {}
  if (!steamId) return lib.backToApp(e, "not_verified");
  try {
    $app.runInTransaction((tx) => {
      // Proven ownership wins over an earlier claim on another account.
      for (const other of tx.findRecordsByFilter("users", "steam_id = {:s} && id != {:u}", "", 0, 0, { s: steamId, u: userId })) {
        other.set("steam_id", "");
        tx.save(other);
      }
      const user = tx.findRecordById("users", userId);
      user.set("steam_id", steamId);
      tx.save(user);
    });
  } catch (_) {
    return lib.backToApp(e, "save_failed");
  }
  return lib.backToApp(e);
});
