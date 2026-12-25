#!/bin/bash
# Starts a throwaway server (own data folder, port 8097) with this folder's migrations and
# hooks, and checks the rules the app relies on. Needs curl and jq. Run by CI on every
# pull request; locally: ./smoke-test.sh (uses ./pocketbase, or PB=/path/to/pocketbase).
set -euo pipefail
cd "$(dirname "$0")"

PB=${PB:-./pocketbase}
URL=http://127.0.0.1:8097
DATA=$(mktemp -d)
"$PB" superuser upsert admin@example.com admin-password-1234 --dir "$DATA" --migrationsDir pb_migrations >/dev/null
"$PB" serve --dir "$DATA" --hooksDir pb_hooks --migrationsDir pb_migrations --http 127.0.0.1:8097 >"$DATA/log" 2>&1 &
SERVER=$!
trap 'kill $SERVER 2>/dev/null; rm -rf "$DATA"' EXIT
for _ in $(seq 50); do curl -sf "$URL/api/health" >/dev/null && break; sleep 0.2; done

FAILED=0
STATUS=""
BODY=""
# call METHOD PATH [TOKEN] [JSON]: sets STATUS and BODY.
call() {
  local args=(-s -o "$DATA/body" -w "%{http_code}" -X "$1" "$URL$2")
  [ -n "${3:-}" ] && args+=(-H "Authorization: $3")
  [ -n "${4:-}" ] && args+=(-H "Content-Type: application/json" -d "$4")
  STATUS=$(curl "${args[@]}")
  BODY=$(cat "$DATA/body")
}
# check LABEL ACTUAL EXPECTED
check() {
  if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1: got '$2', expected '$3' ($BODY)"; FAILED=1; fi
}
signup() {
  call POST /api/collections/users/records "" "{\"email\":\"$1@example.com\",\"password\":\"password-$1\",\"passwordConfirm\":\"password-$1\",\"username\":\"$1\"}"
  check "sign up $1" "$STATUS" 200
  call POST /api/collections/users/auth-with-password "" "{\"identity\":\"$1@example.com\",\"password\":\"password-$1\"}"
  check "sign in $1" "$STATUS" 200
}

call GET "/api/gameboxd/username-available?name=alice"
check "free pseudo is available" "$(jq -r .available <<<"$BODY")" true
call GET "/api/gameboxd/username-available?name=admin"
check "reserved pseudo is not" "$(jq -r .available <<<"$BODY")" false
call GET "/api/gameboxd/username-available?name=kwestd_team"
check "nor is the app's own name" "$(jq -r .available <<<"$BODY")" false

signup alice; ALICE=$(jq -r .token <<<"$BODY"); ALICE_ID=$(jq -r .record.id <<<"$BODY")
signup bob;   BOB=$(jq -r .token <<<"$BODY");   BOB_ID=$(jq -r .record.id <<<"$BODY")
signup carol; CAROL=$(jq -r .token <<<"$BODY")
call POST /api/collections/_superusers/auth-with-password "" '{"identity":"admin@example.com","password":"admin-password-1234"}'
ADMIN=$(jq -r .token <<<"$BODY")

call GET "/api/gameboxd/username-available?name=alice"
check "taken pseudo is not available" "$(jq -r .available <<<"$BODY")" false

# Only the Steam sign-in route writes a Steam id.
STEAM=76561198000000001
call PATCH "/api/collections/users/records/$ALICE_ID" "$ALICE" "{\"steam_id\":\"$STEAM\"}"
check "a player can't claim a Steam id" "$([ "$STATUS" -ge 400 ] && echo refused)" refused
call PATCH "/api/collections/users/records/$ALICE_ID" "$ADMIN" "{\"steam_id\":\"$STEAM\"}"
check "(setup) Steam id set by the server" "$STATUS" 200

# The recommendations server asks whose token it was given.
call GET /api/gameboxd/me "$ALICE"
check "a token names its player" "$(jq -r '"\(.id) \(.username)"' <<<"$BODY")" "$ALICE_ID alice"
call GET /api/gameboxd/me "not-a-token"
check "a made-up token names nobody" "$STATUS" 401

# Library mirror.
GAME=11111111-2222-4333-8444-555555555555
call POST /api/gameboxd/library "" '{"upsert":[]}'
check "library needs an account" "$STATUS" 401
call POST /api/gameboxd/library "$ALICE" "{\"upsert\":[{\"game_id\":\"$GAME\",\"title\":\"Celeste\",\"status\":\"completed\",\"rating\":5,\"genres\":[\"Platformer\"]}]}"
check "library upsert" "$STATUS" 204
call POST /api/gameboxd/library "$ALICE" "{\"upsert\":[{\"game_id\":\"$GAME\",\"title\":\"Celeste\",\"status\":\"platinum\",\"rating\":5,\"genres\":[]}]}"
check "library upsert again (same game)" "$STATUS" 204
call POST /api/gameboxd/library "$ALICE" "{\"upsert\":[{\"game_id\":\"$GAME\",\"title\":\"Celeste\",\"status\":\"platinum\",\"rating\":4.5,\"genres\":[]}]}"
check "library takes half stars" "$STATUS" 204
call POST /api/collections/activities/records "$ALICE" "{\"user_id\":\"$ALICE_ID\",\"kind\":\"rated\",\"game_title\":\"Celeste\",\"rating\":0.5}"
check "so does the feed" "$(jq -r .rating <<<"$BODY")" 0.5
HALF=$(jq -r .id <<<"$BODY")
call DELETE "/api/collections/activities/records/$HALF" "$ALICE"
call GET "/api/collections/library_games/records" "$BOB"
check "a half star comes back whole" "$(jq -r '.items[0].rating' <<<"$BODY")" 4.5
check "a public collection is visible, one row per game" "$(jq -r '.items | map(.status) | join(",")' <<<"$BODY")" platinum
call GET "/api/collections/users/records/$ALICE_ID" "$BOB"
check "a public profile shows its Steam id" "$(jq -r .steam_id <<<"$BODY")" "$STEAM"

# Private profile: collection, Steam id and follows are hidden from others.
call POST /api/collections/follows/records "$BOB" "{\"follower_id\":\"$BOB_ID\",\"followee_id\":\"$ALICE_ID\"}"
check "follow" "$STATUS" 200
call POST /api/collections/follows/records "$BOB" "{\"follower_id\":\"$ALICE_ID\",\"followee_id\":\"$BOB_ID\"}"
check "can't follow in someone else's name" "$([ "$STATUS" -ge 400 ] && echo refused)" refused
call GET /api/collections/follows/records "$CAROL"
check "follows between public profiles are visible" "$(jq -r '.items | length' <<<"$BODY")" 1
call PATCH "/api/collections/users/records/$ALICE_ID" "$ALICE" '{"is_public":false}'
check "profile made private" "$STATUS" 200
call GET "/api/collections/library_games/records" "$BOB"
check "a private collection is hidden" "$(jq -r '.items | length' <<<"$BODY")" 0
call GET "/api/collections/library_games/records" "$ALICE"
check "its owner still sees it" "$(jq -r '.items | length' <<<"$BODY")" 1
call GET "/api/collections/users/records/$ALICE_ID" "$BOB"
check "a private profile is still found" "$(jq -r .username <<<"$BODY")" alice
check "a private profile hides its Steam id" "$(jq -r '.steam_id // ""' <<<"$BODY")" ""
call GET "/api/collections/users/records/$ALICE_ID" "$ALICE"
check "its owner still sees the Steam id" "$(jq -r .steam_id <<<"$BODY")" "$STEAM"
call GET /api/collections/follows/records "$CAROL"
check "a private profile's follows are hidden from others" "$(jq -r '.items | length' <<<"$BODY")" 0
call GET /api/collections/follows/records "$BOB"
check "but not from the follower" "$(jq -r '.items | length' <<<"$BODY")" 1

call POST /api/gameboxd/library "$ALICE" '{"removeAll":true}'
check "library removeAll" "$STATUS" 204
call GET "/api/collections/library_games/records" "$ALICE"
check "the online copy is empty" "$(jq -r '.items | length' <<<"$BODY")" 0

# Private backup: one per player, never readable by anyone else.
REV=aaaaaaaa-2222-4333-8444-555555555555
call PATCH "/api/collections/backups/records/$ALICE_ID" "$ALICE" "{\"revision\":\"$REV\",\"payload\":\"b25l\"}"
check "no backup yet" "$STATUS" 404
call POST /api/collections/backups/records "$ALICE" "{\"id\":\"$ALICE_ID\",\"user_id\":\"$ALICE_ID\",\"revision\":\"$REV\",\"payload\":\"b25l\"}"
check "backup created" "$STATUS" 200
{ printf '{"revision":"%s","payload":"' "$REV"; head -c 5000000 /dev/zero | tr '\0' 'A'; printf '"}'; } >"$DATA/big"
call PATCH "/api/collections/backups/records/$ALICE_ID" "$ALICE" "@$DATA/big"
check "a large backup fits" "$STATUS" 200
call GET "/api/collections/backups/records/$ALICE_ID?fields=revision" "$ALICE"
check "its owner reads it" "$(jq -r .revision <<<"$BODY")" "$REV"
call PATCH "/api/collections/users/records/$ALICE_ID" "$ALICE" '{"is_public":true}'
call GET "/api/collections/backups/records/$ALICE_ID" "$BOB"
check "nobody else does, even on a public profile" "$STATUS" 404
call GET /api/collections/backups/records "$BOB"
check "nor in a list" "$(jq -r '.items | length' <<<"$BODY")" 0
call PATCH "/api/collections/backups/records/$ALICE_ID" "$BOB" '{"payload":"eA=="}'
check "nor overwrites it" "$STATUS" 404
call POST /api/collections/backups/records "$BOB" "{\"id\":\"$BOB_ID\",\"user_id\":\"$ALICE_ID\",\"revision\":\"$REV\",\"payload\":\"eA==\"}"
check "nor creates one in their name" "$STATUS" 400

# The feed: yours and the players you follow, filtered by the server (SocialService.feedFilter).
signup dave; DAVE=$(jq -r .token <<<"$BODY"); DAVE_ID=$(jq -r .record.id <<<"$BODY")
for pair in "$ALICE $ALICE_ID alice-game" "$BOB $BOB_ID bob-game" "$DAVE $DAVE_ID dave-game"; do
  read -r token id title <<<"$pair"
  call POST /api/collections/activities/records "$token" "{\"user_id\":\"$id\",\"kind\":\"played\",\"game_title\":\"$title\"}"
done
FEED=$(jq -rn --arg me "$BOB_ID" '"user_id = \"\($me)\" || user_id.follows_via_followee_id.follower_id ?= \"\($me)\"" | @uri')
call GET "/api/collections/activities/records?filter=$FEED" "$BOB"
check "the feed is yours and the players you follow" "$(jq -r '.items | map(.game_title) | sort | join(",")' <<<"$BODY")" "alice-game,bob-game"

# Likes and comments. Alice (public) shared alice-game; Bob follows her.
post() { call POST "/api/collections/$1/records" "$2" "$3"; }
length() { jq -r '.items | length' <<<"$BODY"; }
call GET "/api/collections/activities/records" "$ALICE"
SHARED=$(jq -r '.items[] | select(.game_title == "alice-game") | .id' <<<"$BODY")
CAROL_ID=$(jq -Rr 'split(".")[1] | gsub("-";"+") | gsub("_";"/") | @base64d | fromjson | .id' <<<"$CAROL")
post likes "$BOB" "{\"activity_id\":\"$SHARED\",\"user_id\":\"$BOB_ID\"}"
check "like" "$STATUS" 200
LIKE=$(jq -r .id <<<"$BODY")
post likes "$BOB" "{\"activity_id\":\"$SHARED\",\"user_id\":\"$BOB_ID\"}"
check "only once" "$STATUS" 400
post likes "$BOB" "{\"activity_id\":\"$SHARED\",\"user_id\":\"$ALICE_ID\"}"
check "not in someone else's name" "$STATUS" 400
post comments "$BOB" "{\"activity_id\":\"$SHARED\",\"user_id\":\"$BOB_ID\",\"text\":\"  Nice!  \"}"
check "comment, trimmed" "$(jq -r .text <<<"$BODY")" "Nice!"
COMMENT=$(jq -r .id <<<"$BODY")
post comments "$BOB" "{\"activity_id\":\"$SHARED\",\"user_id\":\"$BOB_ID\",\"text\":\"   \"}"
check "an empty comment is refused" "$STATUS" 400
post comments "$CAROL" "{\"activity_id\":\"$SHARED\",\"user_id\":\"$CAROL_ID\",\"text\":\"Me too\"}"
check "(setup) Carol comments too" "$STATUS" 200
CAROLS=$(jq -r .id <<<"$BODY")
counts() { call GET "/api/collections/activities/records/$SHARED" "$1"; jq -r '[.likes, .liked, .comments] | join(",")' <<<"$BODY"; }
check "the activity comes with its counts" "$(counts "$BOB")" "1,true,2"
check "liked is per player" "$(counts "$ALICE")" "1,false,2"
call PATCH "/api/collections/comments/records/$COMMENT" "$BOB" '{"text":"changed"}'
check "comments aren't edited" "$([ "$STATUS" -ge 400 ] && echo refused)" refused
call DELETE "/api/collections/comments/records/$COMMENT" "$CAROL"
check "nor deleted by a passer-by" "$STATUS" 404
call PATCH "/api/collections/users/records/$ALICE_ID" "$ALICE" '{"is_public":false}'
call GET /api/collections/comments/records "$BOB"
check "a private profile's comments are hidden" "$(length)" 0
post comments "$BOB" "{\"activity_id\":\"$SHARED\",\"user_id\":\"$BOB_ID\",\"text\":\"hi\"}"
check "and closed" "$STATUS" 400
call PATCH "/api/collections/users/records/$ALICE_ID" "$ALICE" '{"is_public":true}'

# Slurs, threats and calls to suicide are refused, however they're spelled; plain swearing isn't.
for text in "Kill yourself" "va te suicider" "sale PD" "f4ggot" "Bougnoule !"; do
  post comments "$BOB" "{\"activity_id\":\"$SHARED\",\"user_id\":\"$BOB_ID\",\"text\":\"$text\"}"
  check "refused: $text" "$STATUS" 400
done
for text in "Putain, ce boss est dur" "Kill the boss yourself" "En retard, mais quel jeu" "PD: great game" "Le Monténégro"; do
  post comments "$BOB" "{\"activity_id\":\"$SHARED\",\"user_id\":\"$BOB_ID\",\"text\":\"$text\"}"
  check "allowed: $text" "$STATUS" 200
  call DELETE "/api/collections/comments/records/$(jq -r .id <<<"$BODY")" "$BOB"
done
call GET "/api/gameboxd/username-available?name=xx_tarl0uze"
check "nor as a pseudo" "$(jq -r .available <<<"$BODY")" false
call PATCH "/api/collections/users/records/$BOB_ID" "$BOB" '{"bio":"heil hitler"}'
check "nor in a bio" "$STATUS" 400
post activities "$BOB" "{\"user_id\":\"$BOB_ID\",\"kind\":\"reviewed\",\"game_title\":\"Celeste\",\"rating\":1,\"review\":\"va crever\"}"
check "a review is shared without them" "$STATUS$(jq -r .review <<<"$BODY")" 200
call DELETE "/api/collections/activities/records/$(jq -r .id <<<"$BODY")" "$BOB"

# Reports: the server writes down what was said, and only the admin reads them.
post reports "$ALICE" "{\"reporter_id\":\"$ALICE_ID\",\"kind\":\"comment\",\"target_id\":\"$COMMENT\",\"reason\":\"spam\",\"content\":\"made up\"}"
check "report" "$STATUS" 200
post reports "$ALICE" "{\"reporter_id\":\"$ALICE_ID\",\"kind\":\"comment\",\"target_id\":\"$COMMENT\",\"reason\":\"spam\"}"
check "reported once" "$(jq -r '[.data[].code] | unique | join(",")' <<<"$BODY")" validation_not_unique
call GET /api/collections/reports/records "$ALICE"
check "players can't read reports" "$STATUS" 403
call GET /api/collections/reports/records "$ADMIN"
check "the admin sees who and what" "$(jq -r '.items[0] | .player + ": " + .content' <<<"$BODY")" "bob: Nice!"

# Blocking: Alice blocks Dave then Bob (two, so the rules are tried on more than one row).
post blocks "$ALICE" "{\"blocker_id\":\"$ALICE_ID\",\"blocked_id\":\"$DAVE_ID\"}"
post blocks "$ALICE" "{\"blocker_id\":\"$ALICE_ID\",\"blocked_id\":\"$BOB_ID\"}"
check "block" "$STATUS" 200
BLOCK=$(jq -r .id <<<"$BODY")
post blocks "$BOB" "{\"blocker_id\":\"$ALICE_ID\",\"blocked_id\":\"$CAROL_ID\"}"
check "not in someone else's name" "$STATUS" 400
call GET /api/collections/follows/records "$BOB"
check "blocking ends the follow" "$(length)" 0
post follows "$BOB" "{\"follower_id\":\"$BOB_ID\",\"followee_id\":\"$ALICE_ID\"}"
check "which can't be made again" "$STATUS" 400
call GET "/api/collections/users/records/$ALICE_ID" "$BOB"
check "a blocked player doesn't find the profile" "$STATUS" 404
call GET "/api/collections/activities/records/$SHARED" "$BOB"
check "nor the activity" "$STATUS" 404
post comments "$BOB" "{\"activity_id\":\"$SHARED\",\"user_id\":\"$BOB_ID\",\"text\":\"again\"}"
check "nor comments on it" "$STATUS" 400
post likes "$DAVE" "{\"activity_id\":\"$SHARED\",\"user_id\":\"$DAVE_ID\"}"
check "nor likes it" "$STATUS" 400
call GET /api/collections/blocks/records "$BOB"
check "nor is told" "$(length)" 0
PROBE=$(jq -rn --arg a "$ALICE_ID" '"blocks_via_blocked_id.blocker_id ?= \"\($a)\"" | @uri')
call GET "/api/collections/users/records?filter=$PROBE" "$BOB"
check "even by searching for it" "$(length)" 0
call GET /api/collections/activities/records "$ALICE"
check "the other way round too" "$(jq -r '.items | map(.game_title) | sort | join(",")' <<<"$BODY")" "alice-game"
check "their likes and comments don't count any more" "$(counts "$ALICE")" "0,false,1"
call GET /api/collections/comments/records "$ALICE"
check "nor show" "$(jq -r '.items | map(.text) | join(",")' <<<"$BODY")" "Me too"
check "others see everything" "$(counts "$CAROL")" "1,false,2"
call GET "/api/collections/users/records/$BOB_ID" "$ALICE"
check "a blocked player can be found to unblock them" "$(jq -r .username <<<"$BODY")" bob
call DELETE "/api/collections/blocks/records/$BLOCK" "$ALICE"
check "unblock" "$STATUS" 204
check "and everything is back" "$(counts "$BOB")" "1,true,2"
call DELETE "/api/collections/comments/records/$CAROLS" "$ALICE"
check "you can remove a comment under your activity" "$STATUS" 204
call DELETE "/api/collections/likes/records/$LIKE" "$BOB"
check "unlike" "$(counts "$BOB")" "0,false,1"
call DELETE "/api/collections/activities/records/$SHARED" "$ALICE"
call GET /api/collections/comments/records "$BOB"
check "deleting an activity deletes its comments" "$(length)" 0

# Without keys or a mail server, the app is told so.
call POST /api/gameboxd/igdb "" '{"endpoint":"games","query":"fields name;"}'
check "IGDB proxy without keys" "$STATUS" 503
call GET /api/gameboxd/mail-enabled
check "no mail server" "$(jq -r .enabled <<<"$BODY")" false

# Passwords can't be tried without end.
for _ in $(seq 15); do
  call POST /api/collections/users/auth-with-password "" '{"identity":"alice@example.com","password":"wrong-password"}'
done
check "sign-in attempts are limited" "$STATUS" 429

[ "$FAILED" = 0 ] && echo "All server checks passed." || { echo "--- server log ---"; tail -40 "$DATA/log"; exit 1; }
