/// <reference path="../pb_data/types.d.ts" />
// Ratings go by half stars: 0.5 to 5 instead of whole numbers from 1.

const RATED = { library_games: 0, activities: 0.5 };

migrate((app) => {
  for (const [name, min] of Object.entries(RATED)) {
    const collection = app.findCollectionByNameOrId(name);
    const rating = collection.fields.getByName("rating");
    rating.onlyInt = false;
    rating.min = min;
    app.save(collection);
  }
}, (app) => {
  for (const name of Object.keys(RATED)) {
    const collection = app.findCollectionByNameOrId(name);
    const rating = collection.fields.getByName("rating");
    rating.onlyInt = true;
    rating.min = name === "activities" ? 1 : 0;
    app.save(collection);
  }
});
