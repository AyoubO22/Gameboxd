# Graph Report - gameboxd  (2026-12-25)

## Corpus Check
- 134 files · ~111,905 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 23 file(s) not represented in the graph (top: .ttf 5, .plist 3, .xcstrings 3)

## Summary
- 2789 nodes · 6562 edges · 134 communities (104 shown, 30 thin omitted)
- Extraction: 89% EXTRACTED · 11% INFERRED · 0% AMBIGUOUS · INFERRED: 739 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `72bc196c`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- CachedAsyncImage
- .makeCase
- GameStore
- GoalType
- TimerManager
- UsernameSetupView
- Backend
- ShelfPosterLayout
- ProfileView.swift
- SpineFace
- jobs
- Game
- .body
- CodingKeys
- LibraryView
- IGDBService
- SocialService
- AddPlaySessionView
- View
- OnboardingView
- RemoteActivity
- SleeveBack
- GameList
- ShelfViews.swift
- CaseIterable
- env
- .body
- EditProfileView
- PlaySessionLiveActivity.swift
- .body
- AchievementsView.swift
- DemoShelf
- GamingPlatform
- StickerMaker
- PlatformBand
- AccountService
- CodingKeys
- AuthView
- AchievementCategory
- Codable
- RemoteProfile
- SocialService.swift
- Game
- .earned
- CodingKeys
- YearlyGoalWidgetView
- GameDetailView
- .saveGames
- LinkedAccountsView
- FileStore
- StatisticsView.swift
- CaseSolid
- ShelfTip
- Typography
- .body
- SteamSessionSuggestion
- .distinct
- SteamService.swift
- StickerView
- GameStoreTests
- .signIn
- SecurityManager
- lib.js
- Sticker
- SharedDataProvider
- screenshots
- GameboxdWidget.swift
- Gameboxd
- Foundation
- Equatable
- String
- CGFloat
- Plan
- SwiftUI
- PlayStationService
- makeIsolatedStore
- MoodTag
- GameStatus
- OnlineBackup
- String
- StickerService
- TiltMotion
- AccountError
- CurrentGameWidgetView
- RatingBar
- LinkPlatformSheet
- SteamAchievementInfo
- .body
- FileStoreTests
- .saveGameLists
- CodingKeys
- ContentState
- SteamAchievementsSection
- CategoryFilterButton
- PlatformBand
- String
- .init
- BacklogPickWidgetView
- StarRow
- StudioBackdrop
- BacklogPriority
- GameStatus
- GameboxdApp
- PSNTokenStore
- RemoteLibraryGame
- CodingKeys
- ci.yml
- CodingKey
- XCTestCase
- BackupContent
- CodingKeys
- Kwestd
- steps
- 4_half_stars.js
- screenshots-from-log.sh
- PlayStationServiceError
- Barcode
- .swiftlint.yml
- .applySteamSync
- SteamServiceError
- check-archive.py
- smoke-test.sh script
- UsernameStatus
- CLAUDE.md
- start.sh
- 5_reactions.js
- check-translations.py
- with
- testflight.sh

## God Nodes (most connected - your core abstractions)
1. `GameStore` - 206 edges
2. `Game` - 72 edges
3. `SocialService` - 46 edges
4. `GameStatus` - 43 edges
5. `PlatformBand` - 41 edges
6. `CachedAsyncImage` - 39 edges
7. `PlaySession` - 38 edges
8. `RemoteLibraryGame` - 37 edges
9. `ImportedGame` - 33 edges
10. `GameList` - 32 edges

## Surprising Connections (you probably didn't know these)
- `Under the hood` --references--> `FileStore`  [INFERRED]
  README.md → Gameboxd/Services/FileStore.swift
- `Under the hood` --references--> `OnlineBackup`  [INFERRED]
  README.md → Gameboxd/Services/OnlineBackup.swift
- `Under the hood` --references--> `SecurityManager`  [INFERRED]
  README.md → Gameboxd/Services/SecurityManager.swift
- `.body` --calls--> `TogglePlaySessionIntent`  [INFERRED]
  GameboxdWidget/PlaySessionLiveActivity.swift → Gameboxd/Services/PlaySessionActivity.swift
- `makeIsolatedStore()` --calls--> `FileStore`  [INFERRED]
  GameboxdTests/GameStoreTests.swift → Gameboxd/Services/FileStore.swift

## Import Cycles
- None detected.

## Communities (134 total, 30 thin omitted)

### Community 0 - "CachedAsyncImage"
Cohesion: 0.06
Nodes (21): CoreImage, CoreImage.CIFilterBuiltins, CachedAsyncImage, .body, ImageCache, UIColor, Color, metacriticColor() (+13 more)

### Community 1 - ".makeCase"
Cohesion: 0.14
Nodes (12): ContactShadow, .body, GameBox3DView, .body, GameBoxFactory, SeamStrip, .body, UIColor (+4 more)

### Community 2 - "GameStore"
Cohesion: 0.08
Nodes (17): .lockedAchievements, .unlockedAchievements, GameStore, .achievementAlerts, StorageKeys, .averageRating, .backlog, .completedThisYear (+9 more)

### Community 3 - "GoalType"
Cohesion: 0.06
Nodes (33): GoalSuggestion, GoalSuggestions, GoalType, backlogCleared, .description, gamesCompleted, hoursPlayed, .icon (+25 more)

### Community 4 - "TimerManager"
Cohesion: 0.09
Nodes (14): TimerManager, .activityState, .elapsedMinutes, .formattedTime, SavedSession, PlayTimerOverlay, .body, .overlayBackground (+6 more)

### Community 5 - "UsernameSetupView"
Cohesion: 0.06
Nodes (18): MainTabView, .body, SessionAccessoryModifier, FlowLayout, FlowResult, SearchEmptyStateView, .body, SearchResultRow (+10 more)

### Community 6 - "Backend"
Cohesion: 0.08
Nodes (14): Backend, ErrorAnswer, Field, Page, .token, BackendConfig, .isConfigured, .recommendationsURL (+6 more)

### Community 7 - "ShelfPosterLayout"
Cohesion: 0.12
Nodes (10): ShelfPoster, .body, ShelfPosterLayout, Row, .games, ShelfPosterView, .body, .facts (+2 more)

### Community 8 - "ProfileView.swift"
Cohesion: 0.08
Nodes (28): .preview, GoalNotches, .body, MyListsSection, ProfileAvatar, .body, .emoji, .gameArt (+20 more)

### Community 9 - "SpineFace"
Cohesion: 0.12
Nodes (14): BlankFront, CaseContactShadow, .body, .body, Shelf, SpineFace, Ground, black (+6 more)

### Community 10 - "jobs"
Cohesion: 0.15
Nodes (13): name, runs-on, name, runs-on, jobs, archive, build-and-test, server (+5 more)

### Community 11 - "Game"
Cohesion: 0.14
Nodes (17): formatDuration(), Game, .artURL, .coverColor, .daysSinceStarted, .formattedPlayTime, .pegi, PlaySession (+9 more)

### Community 12 - ".body"
Cohesion: 0.05
Nodes (37): DiscoverCache, AboutSection, .body, .dash, .developer, .release, DetailSectionTitle, .body (+29 more)

### Community 13 - "CodingKeys"
Cohesion: 0.12
Nodes (17): CodingKeys, completedAt, completion, coverURL, gameId, genres, isFavorite, isSpoiler (+9 more)

### Community 14 - "LibraryView"
Cohesion: 0.07
Nodes (35): AdvancedFiltersSheet, .body, EmptyStateView, .body, .emptyMessage, FilterButton, FilterChip, .body (+27 more)

### Community 15 - "IGDBService"
Cohesion: 0.14
Nodes (8): IGDBService, Character, Game, .isConfigured, SearchResult, Cover, StickerArt, IGDBServiceTests

### Community 16 - "SocialService"
Cohesion: 0.11
Nodes (9): Reactions, SocialService, .hasLegacyPrivateChoice, .isSharing, .myId, .body, .body, .body (+1 more)

### Community 17 - "AddPlaySessionView"
Cohesion: 0.07
Nodes (31): AddPlaySessionView, .body, .canSave, .gameHeader, CalendarDayCell, .body, .dayNumber, CustomCalendarView (+23 more)

### Community 18 - "View"
Cohesion: 0.15
Nodes (18): ComparisonCard, .body, ComparisonCover, ComparisonValueCell, .body, GameComparisonView, .body, .bothSelected (+10 more)

### Community 19 - "OnboardingView"
Cohesion: 0.11
Nodes (24): BigButton, .body, CaseFan, .body, Hint, .body, OnboardingView, .choices (+16 more)

### Community 20 - "RemoteActivity"
Cohesion: 0.11
Nodes (20): ActivityRow, .hasReactionBar, .sentenceVerb, .verb, .who, FollowButton, .body, PlayerAvatar (+12 more)

### Community 21 - "SleeveBack"
Cohesion: 0.13
Nodes (17): BackFeature, CaseSleeve, .body, PlaySticker, .body, .shows, SleeveBack, .backdrop (+9 more)

### Community 22 - "GameList"
Cohesion: 0.09
Nodes (24): GameList, .color, AddToListSheet, .body, AddGameToListView, .availableGames, .body, CreateListView (+16 more)

### Community 23 - "ShelfViews.swift"
Cohesion: 0.11
Nodes (27): CaseCastShadow, .body, CaseFilm, .body, CaseInsert, .body, FilmReflection, GameSpine (+19 more)

### Community 24 - "CaseIterable"
Cohesion: 0.07
Nodes (30): ProfileSection, .icon, .id, lists, stickers, .title, year, LocalizedLabel (+22 more)

### Community 25 - "env"
Cohesion: 0.07
Nodes (26): description, required, env, ARCHIVE_PATH, EXPORT_PATH, KEYCHAIN, KEYCHAIN_PASSWORD, PROJECT (+18 more)

### Community 27 - "EditProfileView"
Cohesion: 0.13
Nodes (14): UserProfile, AvatarKind, emoji, game, photo, .themeColor, EditProfileView, .body (+6 more)

### Community 28 - "PlaySessionLiveActivity.swift"
Cohesion: 0.11
Nodes (12): ActivityKit, AppIntents, PlaySessionAttributes, PlaySessionControl, TogglePlaySessionIntent, LockScreenView, .body, PauseButton (+4 more)

### Community 29 - ".body"
Cohesion: 0.17
Nodes (10): AchievementToast, .body, ContentView, .body, Achievement, .progressPercentage, AchievementsView, .filteredAchievements (+2 more)

### Community 30 - "AchievementsView.swift"
Cohesion: 0.16
Nodes (15): AchievementCard, .body, .color, achievementColor(), AchievementDetailSheet, .body, .color, AchievementProgressHeader (+7 more)

### Community 31 - "DemoShelf"
Cohesion: 0.21
Nodes (3): DemoFeedView, .body, DemoShelf

### Community 32 - "GamingPlatform"
Cohesion: 0.09
Nodes (22): GamingPlatform, .accentColor, .color, .description, .icon, .id, playstation, .setupInstructions (+14 more)

### Community 33 - "StickerMaker"
Cohesion: 0.19
Nodes (3): StickerMaker, Cutout, Print

### Community 34 - "PlatformBand"
Cohesion: 0.11
Nodes (15): CaseFront, .insert, .panel, CaseOptics, CasePlastic, CaseSpec, PlatformBand.Kind, .isDVD (+7 more)

### Community 35 - "AccountService"
Cohesion: 0.23
Nodes (6): AccountService, AuthAnswer, Availability, .isSignedIn, MailStatus, .usernameHint

### Community 36 - "CodingKeys"
Cohesion: 0.11
Nodes (19): CodingKeys, backgroundImage, backgroundImageAdditional, descriptionRaw, developers, esrbRating, genres, id (+11 more)

### Community 37 - "AuthView"
Cohesion: 0.18
Nodes (10): AuthSecureField, .body, AuthTextField, .body, AuthView, AlertContent, .body, .normalizedUsername (+2 more)

### Community 38 - "AchievementCategory"
Cohesion: 0.16
Nodes (12): AchievementCategory, collection, dedication, exploration, .icon, social, time, AchievementDefinition (+4 more)

### Community 39 - "Codable"
Cohesion: 0.07
Nodes (37): Combine, Empty, IGDBCatalog, Entry, Company, Cover, Named, Shelf (+29 more)

### Community 40 - "RemoteProfile"
Cohesion: 0.14
Nodes (15): RemoteProfile, BlockedPlayerNotice, .body, BlockedPlayersView, .body, ReactionBar, .body, UnblockButton (+7 more)

### Community 41 - "SocialService.swift"
Cohesion: 0.10
Nodes (17): Block, Follow, RecordId, ReportKind, activity, comment, player, ReportReason (+9 more)

### Community 42 - "Game"
Cohesion: 0.22
Nodes (4): .games, ShowcasePicker, .body, .candidates

### Community 44 - "CodingKeys"
Cohesion: 0.10
Nodes (20): CodingKeys, backgroundImage, description, descriptionRaw, developers, esrbRating, genres, id (+12 more)

### Community 45 - "YearlyGoalWidgetView"
Cohesion: 0.17
Nodes (12): BacklogPickWidget, .body, CurrentGameWidget, .body, GameboxdWidgets, .body, YearlyGoalWidget, .body (+4 more)

### Community 46 - "GameDetailView"
Cohesion: 0.17
Nodes (9): FaceOutCase, .body, .body, .shelf, .body, GameDetailView, .hasUnsavedChanges, .body (+1 more)

### Community 48 - "LinkedAccountsView"
Cohesion: 0.16
Nodes (15): AuthenticationServices, ImportedGame, .completionPercentage, AddAllImportedButton, .body, AllImportedGamesView, .body, .filteredGames (+7 more)

### Community 50 - "StatisticsView.swift"
Cohesion: 0.07
Nodes (39): Charts, AdditionalStatsView, .body, .completionRate, ChartContainer, .body, .chartTitle, ChartTypeButton (+31 more)

### Community 51 - "CaseSolid"
Cohesion: 0.20
Nodes (7): CaseMesh, ProfileStep, Stop, CaseSolid, .insertHeight, .panel, .spineRun

### Community 52 - "ShelfTip"
Cohesion: 0.16
Nodes (9): EnvironmentValues, ShelfTip, .image, .message, .title, SpinCaseTip, .image, .message (+1 more)

### Community 53 - "Typography"
Cohesion: 0.06
Nodes (40): CoreText, CardStyle, DS, Colors, Radius, Spacing, Typography, .body (+32 more)

### Community 54 - ".body"
Cohesion: 0.06
Nodes (30): LegalPage, .id, privacy, Section, .sections, terms, .title, LegalView (+22 more)

### Community 55 - "SteamSessionSuggestion"
Cohesion: 0.20
Nodes (5): SteamSessionSuggestion, SteamSync, SteamSyncRules, .body, .unverifiedSteamId

### Community 56 - ".distinct"
Cohesion: 0.06
Nodes (22): APIKeyWarningView, .body, BacklogSuggestion, DiscoverView, .body, EndcapFeature, StoreShelf, .body (+14 more)

### Community 57 - "SteamService.swift"
Cohesion: 0.18
Nodes (16): SteamAchievement, SteamConfig, .isConfigured, SteamGame, .coverURL, .headerURL, .lastPlayedDate, SteamOwnedGames (+8 more)

### Community 58 - "StickerView"
Cohesion: 0.15
Nodes (9): CopiedBadge, .body, copyPNG(), HoloSheen, LockedStickerSlot, .body, StickerView, .art (+1 more)

### Community 60 - ".signIn"
Cohesion: 0.17
Nodes (3): NoRedirects, PlayStationConfig, .signInURL

### Community 61 - "SecurityManager"
Cohesion: 0.21
Nodes (4): SecurityManager, .isFormValid, SecurityManagerTests, Under the hood

### Community 62 - "lib.js"
Cohesion: 0.17
Nodes (18): baseURL(), callbackURL(), checkProfileWords(), env(), igdb(), igdbToken(), isOffensive(), isOffensiveName() (+10 more)

### Community 63 - "Sticker"
Cohesion: 0.13
Nodes (12): Sticker, .hasArt, .isHolo, .isOutOfArt, Reason, completed, .isPlaytime, .label (+4 more)

### Community 64 - "SharedDataProvider"
Cohesion: 0.23
Nodes (5): SharedDataProvider, Keys, Snapshot, WidgetGame, WidgetKit

### Community 65 - "screenshots"
Cohesion: 0.09
Nodes (22): RAWG_API_KEY, jobs, screenshots, name, on, pull_request, workflow_dispatch, contents (+14 more)

### Community 66 - "GameboxdWidget.swift"
Cohesion: 0.20
Nodes (7): BacklogPickEntry, BacklogPickProvider, CurrentGameEntry, CurrentGameProvider, YearlyGoalEntry, .progress, YearlyGoalProvider

### Community 68 - "Foundation"
Cohesion: 0.06
Nodes (16): CryptoKit, Foundation, Recommendations, Pick, RecommendationService, Access, CodingKeys, accessToken (+8 more)

### Community 69 - "Equatable"
Cohesion: 0.20
Nodes (13): TokenResponse, PSNGameListResponse, PSNGameTitle, PSNPlayedTitle, Concept, PSNPlayedTitlesResponse, PSNProfileResponse, PSNTrophyCounts (+5 more)

### Community 70 - "String"
Cohesion: 0.46
Nodes (3): SteamPlayerSummary, SteamRequest, SteamService

### Community 71 - "CGFloat"
Cohesion: 0.07
Nodes (38): CaseHeader, .body, FrontPrint, PEGIBadge, .body, .color, PrintGrain, SpineFont (+30 more)

### Community 73 - "SwiftUI"
Cohesion: 0.24
Nodes (3): SwiftUI, TipKit, UserNotifications

### Community 75 - "makeIsolatedStore"
Cohesion: 0.14
Nodes (3): AccountSpacesTests, makeIsolatedStore(), PSNLibraryTests

### Community 76 - "MoodTag"
Cohesion: 0.15
Nodes (13): MoodTag, addictive, beautiful, challenging, .color, emotional, fun, .icon (+5 more)

### Community 77 - "GameStatus"
Cohesion: 0.20
Nodes (10): GameStatus, .color, completed, .icon, none, platinum, playing, shelved (+2 more)

### Community 78 - "OnlineBackup"
Cohesion: 0.22
Nodes (4): OnlineBackup, .isOn, Record, State

### Community 79 - "String"
Cohesion: 0.10
Nodes (17): NewActivity, NewFollow, RemoteActivity, Author, CodingKeys, displayName, username, Expand (+9 more)

### Community 81 - "TiltMotion"
Cohesion: 0.28
Nodes (5): CoreMotion, TiltMotion, .body, .body, Observation

### Community 82 - "AccountError"
Cohesion: 0.22
Nodes (8): AccountError, confirmEmail, .errorDescription, invalidUsername, message, noMailServer, notConfigured, usernameTaken

### Community 83 - "CurrentGameWidgetView"
Cohesion: 0.33
Nodes (4): CurrentGameWidgetView, .body, .emptyView, formatPlayTime()

### Community 84 - "RatingBar"
Cohesion: 0.17
Nodes (11): ComparisonSubRatingRow, .body, .leftIsWinner, .rightIsWinner, PickerSide, .id, left, right (+3 more)

### Community 85 - "LinkPlatformSheet"
Cohesion: 0.24
Nodes (3): LinkPlatformSheet, .body, .playStationSignIn

### Community 87 - ".body"
Cohesion: 0.30
Nodes (6): .body, albumEntries(), StickerAlbumSection, .body, StickerAlbumView, .body

### Community 89 - ".saveGameLists"
Cohesion: 0.08
Nodes (3): ExportData, CustomTagsView, .body

### Community 90 - "CodingKeys"
Cohesion: 0.14
Nodes (14): CodingKeys, comments, createdAt, expand, gameCoverURL, gameTitle, id, kind (+6 more)

### Community 92 - "SteamAchievementsSection"
Cohesion: 0.24
Nodes (4): SteamAchievementsSection, .body, SteamSuggestionsBanner, .body

### Community 94 - "PlatformBand"
Cohesion: 0.11
Nodes (18): .capHeight, .caseHeight, .spineCorner, .spineWidth, PlatformBand, Kind, mac, mobile (+10 more)

### Community 95 - "String"
Cohesion: 0.20
Nodes (3): PSNLibrary, PSNUserProfileResponse, Avatar

### Community 97 - "BacklogPickWidgetView"
Cohesion: 0.67
Nodes (3): BacklogPickWidgetView, .body, .emptyView

### Community 98 - "StarRow"
Cohesion: 0.06
Nodes (21): CompactGameCard, .body, GameCard, .body, StarRating, .body, .shown, .step (+13 more)

### Community 99 - "StudioBackdrop"
Cohesion: 0.25
Nodes (3): HapticManager, StudioBackdrop, .body

### Community 100 - "BacklogPriority"
Cohesion: 0.20
Nodes (10): BacklogPriority, .color, high, .icon, .label, low, medium, .sortOrder (+2 more)

### Community 101 - "GameStatus"
Cohesion: 0.17
Nodes (8): GameDifficulty, custom, easy, hard, normal, veryHard, AppLocaleTests, .isFrench

### Community 102 - "GameboxdApp"
Cohesion: 0.12
Nodes (3): GameboxdApp, .body, NotificationDelegate

### Community 105 - "RemoteLibraryGame"
Cohesion: 0.09
Nodes (9): UUID, .serverId, LibrarySync, LibraryChange, RemoteLibraryGame, .asGame, .gameStatus, .id (+1 more)

### Community 107 - "CodingKeys"
Cohesion: 0.25
Nodes (8): CodingKeys, avatarURL, bio, displayName, id, isPublic, steamId, username

### Community 108 - "ci.yml"
Cohesion: 0.20
Nodes (9): concurrency, cancel-in-progress, group, name, on, pull_request, push, branches (+1 more)

### Community 109 - "CodingKey"
Cohesion: 0.20
Nodes (9): CodingKeys, user, CodingKeys, activityId, createdAt, expand, id, text (+1 more)

### Community 115 - "CodingKeys"
Cohesion: 0.50
Nodes (4): CodingKeys, accountId, earnedTrophies, trophyLevel

### Community 116 - "Kwestd"
Cohesion: 0.22
Nodes (8): Credits, Getting started, Kwestd, Project status, Project structure, Recommendations (optional), Sending a build to TestFlight, What it does

### Community 121 - "steps"
Cohesion: 0.39
Nodes (9): steps, steps, steps, if, name, run, uses, working-directory (+1 more)

### Community 125 - "PlayStationServiceError"
Cohesion: 0.20
Nodes (9): PlayStationServiceError, decodingError, .errorDescription, invalidNPSSO, networkError, notSignedIn, rateLimited, signInFailed (+1 more)

### Community 126 - "Barcode"
Cohesion: 0.67
Nodes (3): Barcode, .body, .smallPrint

### Community 127 - ".swiftlint.yml"
Cohesion: 0.40
Nodes (4): disabled_rules, excluded, included, opt_in_rules

### Community 130 - "SteamServiceError"
Cohesion: 0.22
Nodes (9): SteamServiceError, decodingError, .errorDescription, invalidSteamId, networkError, noGamesFound, notConfigured, profilePrivate (+1 more)

### Community 132 - "smoke-test.sh script"
Cohesion: 0.61
Nodes (7): call(), check(), counts(), length(), post(), smoke-test.sh script, signup()

### Community 134 - "UsernameStatus"
Cohesion: 0.40
Nodes (5): UsernameStatus, available, checking, taken, unknown

### Community 141 - "5_reactions.js"
Cohesion: 0.38
Nodes (3): didNotBlockMe(), notBlocked(), visible()

### Community 150 - "with"
Cohesion: 0.50
Nodes (4): with, name, path, retention-days

## Knowledge Gaps
- **493 isolated node(s):** `.subtitle`, `.cost`, `Vision`, `.body`, `.body` (+488 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 845 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **30 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `GameStore` connect `GameStore` to `GoalType`, `ProfileView.swift`, `Game`, `.body`, `LibraryView`, `AddPlaySessionView`, `GameList`, `EditProfileView`, `.body`, `DemoShelf`, `GamingPlatform`, `AchievementCategory`, `Game`, `GameDetailView`, `.saveGames`, `LinkedAccountsView`, `FileStore`, `StatisticsView.swift`, `.body`, `SteamSessionSuggestion`, `.distinct`, `GameStoreTests`, `Sticker`, `SharedDataProvider`, `Foundation`, `SwiftUI`, `makeIsolatedStore`, `OnlineBackup`, `LinkPlatformSheet`, `.body`, `FileStoreTests`, `.saveGameLists`, `GameboxdApp`, `RemoteLibraryGame`, `BackupContent`, `.applySteamSync`?**
  _High betweenness centrality (0.135) - this node is a cross-community bridge._
- **Are the 38 inferred relationships involving `GameStore` (e.g. with `.body` and `.recentlyUnlocked`) actually correct?**
  _`GameStore` has 38 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.subtitle`, `.cost`, `Vision` to the rest of the system?**
  _493 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `CachedAsyncImage` be split into smaller, more focused modules?**
  _Cohesion score 0.06219918548685672 - nodes in this community are weakly interconnected._
- **Why does `UUID` connect `RemoteLibraryGame` to `GameStore`, `Backend`, `Game`, `SocialService`, `GameList`, `EditProfileView`, `GamingPlatform`, `AchievementCategory`, `RemoteProfile`, `SocialService.swift`, `.saveGames`, `LinkedAccountsView`, `SteamSessionSuggestion`, `Sticker`, `Plan`, `OnlineBackup`, `String`, `StickerService`, `PSNTokenStore`, `.applySteamSync`?**
  _High betweenness centrality (0.100) - this node is a cross-community bridge._
- **Are the 48 inferred relationships involving `Game` (e.g. with `.earned()` and `.push()`) actually correct?**
  _`Game` has 48 INFERRED edges - model-reasoned connections that need verification._
- **Should `.makeCase` be split into smaller, more focused modules?**
  _Cohesion score 0.14285714285714285 - nodes in this community are weakly interconnected._