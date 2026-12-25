# Kwestd

Formerly Gameboxd: the repository, the code and the bundle identifier keep that name.

**Letterboxd for video games.** An iOS app to rate, review and track the games you play, built with SwiftUI.

[![CI](https://github.com/AyoubO22/Gameboxd/actions/workflows/ci.yml/badge.svg)](https://github.com/AyoubO22/Gameboxd/actions/workflows/ci.yml)
![iOS 26+](https://img.shields.io/badge/iOS-26%2B-blue)
![Swift](https://img.shields.io/badge/Swift-SwiftUI-orange)

## What it does

- **Your library as a shelf.** Games you're playing stand face out, everything else spine out, on walnut planks. Each game has a status: playing, want to play, completed, platinum or shelved.
- **The box in 3D.** Open a game and its case turns in RealityKit: cover on the front, a spine in the cover's color, your notes on the back. Drag it and it keeps its momentum.
- **Shareable shelf.** Your bookcase as a picture the size of a phone story.
- **Ratings and reviews.** Ratings by half stars, written reviews with a spoiler flag, mood tags, custom tags and your own lists.
- **Play sessions.** A live play timer, and a diary with a calendar of every session you logged.
- **Stats.** Swift Charts of games per month, genres and platforms, plus total play time, for any period.
- **Goals and achievements.** Monthly goals and 19 achievements to unlock.
- **Friends.** Follow players, see what they play, like and comment. Block or report anyone.
- **Backlog picker.** Can't choose what to play next? Spin the wheel.
- **Discover.** Trending games, new releases, top rated, upcoming and similar games from RAWG's database of 500,000+ titles, with portrait box art from IGDB.
- **The rest.** Share cards in four styles, a home screen widget, Sign in with Apple, and an interface in English and French.

## Under the hood

- **SwiftUI and MVVM.** A `@MainActor` store injected with `@EnvironmentObject`, and async/await networking.
- **Storage.** Collections are saved as JSON files in Application Support with atomic writes (`FileStore`). Data from older versions is migrated from UserDefaults on first launch, and games, sessions, lists and goals can sync across devices through iCloud key-value storage. With an account, everything you write is also backed up on the Gameboxd server (`OnlineBackup`), readable only by you, and restored on a new phone.
- **Security.** Face ID and Touch ID, Keychain storage, and AES-GCM encryption and key derivation with CryptoKit (`SecurityManager`).
- **Moderation.** The server refuses slurs, threats and calls to suicide (`server/pb_hooks/lib.js`), in comments, reviews and profiles. Terms and privacy policy live in `LegalView.swift`; the public contact address goes in `AppInfo.contactEmail`.
- **No secrets in the repo.** API keys are injected at build time from a gitignored `Secrets.xcconfig`.
- **Tests and CI.** 26 unit tests cover the store, file storage, IGDB title matching, security and the play timer. GitHub Actions builds, tests and runs SwiftLint on every push, and a release workflow archives the app and uploads it to TestFlight on version tags.

## Project status

| Part | Status |
| --- | --- |
| iOS app: library, diary, stats, goals, achievements, discover | ✅ Works |
| RAWG game data | ✅ Works with your own API key |
| IGDB box art | ✅ Optional, through the Gameboxd server's `igdb` route (Twitch app ID and secret stay on the server) |
| Home screen widget | ✅ Separate target, shares data through an App Group |
| Steam | ⚠️ Real REST client, through the Gameboxd server's `steam` route (Steam Web API key stays on the server) |
| PlayStation, Google sign-in | ⚠️ Stubs that show the intended API shape |
| Friends: feed, likes, comments, blocking and reports | ✅ Through the Gameboxd server. Reports land in its `reports` collection, read in the admin console |

## Getting started

You need Xcode 26 and the iOS 26 SDK.

```bash
git clone https://github.com/AyoubO22/Gameboxd.git
cd Gameboxd
cp Secrets.xcconfig.example Secrets.xcconfig
```

Put your RAWG key in `Secrets.xcconfig` (free at [rawg.io/apidocs](https://rawg.io/apidocs)).

Accounts, social, IGDB box art and Steam import go through the Gameboxd server in `server/`: [PocketBase](https://pocketbase.io) (one binary, SQLite) with the schema in `server/pb_migrations` and the routes in `server/pb_hooks`. To run it on a Mac:

```bash
cd server
curl -L -o pb.zip https://github.com/pocketbase/pocketbase/releases/download/v0.40.6/pocketbase_0.40.6_darwin_arm64.zip
unzip pb.zip pocketbase && rm pb.zip
cp .env.example .env   # IGDB_CLIENT_ID, IGDB_CLIENT_SECRET, STEAM_API_KEY, STEAM_LINK_SECRET
./start.sh
```

Then set `SERVER_HOST = <your Mac's name>.local:8090` in `Secrets.xcconfig` (System Settings → General → Sharing shows the name). The iPhone reaches the server only while the Mac is awake and on the same Wi-Fi. The admin dashboard is at http://localhost:8090/_/.

The server limits sign-in attempts and proxy calls per address and backs its database up every day at 13:00 (`server/pb_data/backups`, last 7 kept); both are set by `server/pb_migrations/2_hardening.js`. It speaks plain http: use it on a Wi-Fi you trust, or put it behind [Tailscale](https://tailscale.com) to reach it encrypted from anywhere. "Mot de passe oublié" needs a mail server (admin dashboard → Settings → Mail settings). `server/smoke-test.sh` checks the migrations, hooks and access rules against a throwaway server; CI runs it.

`STEAM_LINK_SECRET` is any long random string (`openssl rand -hex 32`). The Steam sign-in route puts a player's Steam id on their profile only after they sign in through Steam, so nobody can claim someone else's account.

### Recommendations (optional)

Discover's "Jeux pour toi" shelf comes from a second server, [kwestd-backend](https://github.com/AyoubO22/kwestd-backend) (Java). Start it with `KWESTD_POCKETBASE_URL` pointing at the server above, then set `KWESTD_HOST = <your Mac's name>.local:8080` in `Secrets.xcconfig`. The app signs in to it with the account it already has: that server asks PocketBase whose token it is (`GET /api/gameboxd/me`). A private profile sends no games and gets popular ones instead. Without this server, or while it's down, the rest of the app works as usual.

Then open `Gameboxd.xcodeproj`, pick an iPhone simulator and run.

Texts are written in French in the code; their English translations are in `Gameboxd/Localizable.xcstrings` (and `GameboxdWidget/Localizable.xcstrings` for the widgets). After a build, `python3 scripts/check-translations.py ~/Library/Developer/Xcode/DerivedData` lists the ones that are missing; CI runs it.

The app also builds without any key: RAWG calls then return empty results.

### Sending a build to TestFlight

`./scripts/testflight.sh` archives the App Store version on the Mac and checks it for what Apple refuses; nothing leaves the Mac. Add `--send` to upload it. It signs with the Apple account set up in Xcode, and numbers builds by commit count. The app has to exist in App Store Connect first.

## Project structure

```text
Gameboxd/
├── Models/             Game, Achievement, Goal, LinkedAccount
├── ViewModels/         GameStore (app state), TimerManager (play sessions)
├── Views/Screen/       Library, Diary, Discover, Statistics, Goals, Backlog, Profile…
├── Views/Components/   ShelfViews, GameBox3DView, PlayTimerView, StarRating, GameCard
├── Services/           RAWG, IGDB, Steam, FileStore, SecurityManager, sign-in
└── Utils/              DesignSystem, CachedAsyncImage, haptics
GameboxdWidget/         home screen widget
GameboxdTests/          unit tests
```

## Credits

Game data from [RAWG](https://rawg.io), box art from [IGDB](https://www.igdb.com), and the idea from [Letterboxd](https://letterboxd.com).
