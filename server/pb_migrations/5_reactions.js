/// <reference path="../pb_data/types.d.ts" />
// Likes and comments on activities, blocking a player, and reports for the person who runs
// the server. Blocking works both ways: neither player sees the other's activity,
// collection, likes or comments any more.

const UUID = "^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$";
const UUID_GEN = "[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}";
const SIGNED_IN = '@request.auth.id != ""';
const MINE = SIGNED_IN + " && user_id = @request.auth.id";

// `player` is a path to a user. "!=" on a list of records holds when none of them matches.
const didNotBlockMe = (player) => `${player}.blocks_via_blocker_id.blocked_id != @request.auth.id`;
const notBlocked = (player) => `${didNotBlockMe(player)} && ${player}.blocks_via_blocked_id.blocker_id != @request.auth.id`;
const visible = (player) => `${SIGNED_IN} && (${player} = @request.auth.id || (${player}.is_public = true && ${notBlocked(player)}))`;

const FOLLOW = SIGNED_IN + " && follower_id = @request.auth.id && followee_id != @request.auth.id";

function create(app, name, { fields, indexes, rules }) {
  const collection = new Collection({ type: "base", name });
  const id = collection.fields.getByName("id");
  id.pattern = UUID;
  id.autogeneratePattern = UUID_GEN;
  id.min = 36;
  id.max = 36;
  for (const field of fields) collection.fields.add(field);
  collection.fields.add(new AutodateField({ name: "created_at", onCreate: true }));
  collection.indexes = indexes;
  for (const rule of Object.keys(rules)) collection[rule] = rules[rule];
  app.save(collection);
}

function relation(name, target) {
  return new RelationField({ name, required: true, collectionId: target.id, maxSelect: 1, cascadeDelete: true });
}

function setRules(app, name, rules) {
  const collection = app.findCollectionByNameOrId(name);
  for (const rule of Object.keys(rules)) collection[rule] = rules[rule];
  app.save(collection);
}

migrate((app) => {
  const users = app.findCollectionByNameOrId("users");
  const activities = app.findCollectionByNameOrId("activities");

  // Nobody is told they were blocked: only the player who blocks sees the record.
  const myBlocks = SIGNED_IN + " && blocker_id = @request.auth.id";
  create(app, "blocks", {
    fields: [relation("blocker_id", users), relation("blocked_id", users)],
    indexes: [
      "CREATE UNIQUE INDEX idx_blocks_pair ON blocks (blocker_id, blocked_id)",
      "CREATE INDEX idx_blocks_blocked ON blocks (blocked_id)",
    ],
    rules: { listRule: myBlocks, viewRule: myBlocks, createRule: myBlocks + " && blocked_id != @request.auth.id", deleteRule: myBlocks },
  });

  const onVisibleActivity = visible("activity_id.user_id");
  const readable = `${onVisibleActivity} && (user_id = @request.auth.id || (${notBlocked("user_id")}))`;
  create(app, "likes", {
    fields: [relation("activity_id", activities), relation("user_id", users)],
    indexes: [
      "CREATE UNIQUE INDEX idx_likes_pair ON likes (activity_id, user_id)",
      "CREATE INDEX idx_likes_user_time ON likes (user_id, created_at)",
    ],
    rules: { listRule: readable, viewRule: readable, createRule: `${onVisibleActivity} && user_id = @request.auth.id`, deleteRule: MINE },
  });

  create(app, "comments", {
    fields: [relation("activity_id", activities), relation("user_id", users), new TextField({ name: "text", required: true, max: 500 })],
    indexes: [
      "CREATE INDEX idx_comments_activity_time ON comments (activity_id, created_at)",
      "CREATE INDEX idx_comments_user_time ON comments (user_id, created_at)",
    ],
    rules: {
      listRule: readable,
      viewRule: readable,
      createRule: `${onVisibleActivity} && user_id = @request.auth.id`,
      // Yours, or anyone's under what you shared.
      deleteRule: SIGNED_IN + " && (user_id = @request.auth.id || activity_id.user_id = @request.auth.id)",
    },
  });

  // Read in the admin console only. pb_hooks fills in who and what was reported.
  create(app, "reports", {
    fields: [
      relation("reporter_id", users),
      new SelectField({ name: "kind", required: true, maxSelect: 1, values: ["player", "activity", "comment"] }),
      new TextField({ name: "target_id", required: true, pattern: UUID }),
      new SelectField({ name: "reason", required: true, maxSelect: 1, values: ["harassment", "hate", "sexual", "spam", "other"] }),
      new TextField({ name: "player", max: 60 }),
      new TextField({ name: "content", max: 3000 }),
      new BoolField({ name: "handled" }),
    ],
    indexes: ["CREATE UNIQUE INDEX idx_reports_once ON reports (reporter_id, kind, target_id)"],
    rules: { createRule: SIGNED_IN + " && reporter_id = @request.auth.id" },
  });

  for (const name of ["activities", "library_games"]) {
    setRules(app, name, { listRule: visible("user_id"), viewRule: visible("user_id") });
  }
  // The players you blocked stay readable, so you can unblock them.
  const found = `${SIGNED_IN} && (id = @request.auth.id || blocks_via_blocker_id.blocked_id != @request.auth.id)`;
  setRules(app, "users", { listRule: found, viewRule: found });
  setRules(app, "follows", { createRule: `${FOLLOW} && ${notBlocked("followee_id")}` });
}, (app) => {
  const before = SIGNED_IN + " && (user_id = @request.auth.id || user_id.is_public = true)";
  for (const name of ["activities", "library_games"]) setRules(app, name, { listRule: before, viewRule: before });
  setRules(app, "users", { listRule: SIGNED_IN, viewRule: SIGNED_IN });
  setRules(app, "follows", { createRule: FOLLOW });
  for (const name of ["reports", "comments", "likes", "blocks"]) app.delete(app.findCollectionByNameOrId(name));
});
