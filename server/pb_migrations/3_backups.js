/// <reference path="../pb_data/types.d.ts" />
// Private online backup of each player's data: diary, lists, private notes, goals… One
// record per player, whose id is the player's own id. Unlike library_games, only its owner
// can ever read it, whether their profile is public or not.

const UUID = "^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$";
const MINE = '@request.auth.id != "" && user_id = @request.auth.id';

migrate((app) => {
  const users = app.findCollectionByNameOrId("users");
  const backups = new Collection({ type: "base", name: "backups" });
  const id = backups.fields.getByName("id");
  id.pattern = UUID;
  id.autogeneratePattern = ""; // always given by the app: the player's id
  id.min = 36;
  id.max = 36;
  backups.fields.add(new RelationField({ name: "user_id", required: true, collectionId: users.id, maxSelect: 1, cascadeDelete: true }));
  // Changes with every backup, so a phone sees when another one wrote since.
  backups.fields.add(new TextField({ name: "revision", required: true, pattern: UUID }));
  // JSON, compressed (zlib) then base64.
  backups.fields.add(new TextField({ name: "payload", required: true, max: 10000000 }));
  backups.fields.add(new AutodateField({ name: "updated_at", onCreate: true, onUpdate: true }));
  backups.indexes = ["CREATE UNIQUE INDEX idx_backups_user ON backups (user_id)"];
  backups.listRule = MINE;
  backups.viewRule = MINE;
  backups.createRule = MINE + " && id = @request.auth.id";
  backups.updateRule = MINE + " && (@request.body.user_id:isset = false || @request.body.user_id = @request.auth.id)";
  backups.deleteRule = MINE;
  app.save(backups);
}, (app) => {
  app.delete(app.findCollectionByNameOrId("backups"));
});
