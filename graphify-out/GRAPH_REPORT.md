# Graph Report - gameboxd  (2026-12-25)

## Corpus Check
- 134 files · ~111,904 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 23 file(s) not represented in the graph (top: .ttf 5, .plist 3, .xcstrings 3)

## Summary
- 2788 nodes · 6564 edges · 149 communities (115 shown, 34 thin omitted)
- Extraction: 89% EXTRACTED · 11% INFERRED · 0% AMBIGUOUS · INFERRED: 741 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `16d2c78a`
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
- GameDetailSections.swift
- CodingKeys
- LibraryView
- IGDBService
- UUID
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
- GameShareCard
- Typography
- .body
- DemoShelf
- GamingPlatform
- StickerMaker
- PlatformBand
- AccountService
- CodingKeys
- AuthView
- RAWGService
- Codable
- RemoteProfile
- SocialService.swift
- .saveUserProfile
- .earned
- CodingKeys
- .body
- .body
- .saveGames
- LinkedAccountsView
- FileStore
- StatisticsView.swift
- CaseSolid
- RecommendationService
- EmptyState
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
- PlayTimerOverlay
- screenshots
- GameboxdWidget.swift
- Gameboxd
- RecommendationTests
- Equatable
- ZoomableImage
- CGFloat
- Decodable
- SwiftUI
- PlayStationService
- makeIsolatedStore
- MoodTag
- AboutSection
- OnlineBackup
- RemoteComment
- StickerService
- GameDetailHeader
- AccountError
- LegalPage
- RatingBar
- LinkPlatformSheet
- ImportedGame
- .body
- FileStoreTests
- .saveGameLists
- CodingKeys
- Shelf
- SteamAchievementsSection
- BackendConfig
- Kind
- String
- Kind
- NotificationsSettingsView
- StarRow
- StudioBackdrop
- BacklogPriority
- GameStatus
- GameboxdApp
- PressableCardStyle
- PSNTokenStore
- RemoteLibraryGame
- String
- CodingKeys
- ci.yml
- CodingKey
- XCTestCase
- iCloudSyncView
- Reactions
- ShareSheet
- BackupContent
- CodingKeys
- Kwestd
- .refreshRecommendations
- ProfileSection
- FrontPrint
- steps
- Foundation
- 4_half_stars.js
- screenshots-from-log.sh
- PlayStationServiceError
- Barcode
- .swiftlint.yml
- .applySteamSync
- .body
- SteamServiceError
- check-archive.py
- smoke-test.sh script
- UsernameStatus
- CLAUDE.md
- start.sh
- 5_reactions.js
- check-translations.py
- PlankTop
- ExportData
- .score
- with
- Font.TextStyle
- Step
- testflight.sh

## God Nodes (most connected - your core abstractions)
1. `GameStore` - 210 edges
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

## Communities (149 total, 34 thin omitted)

### Community 0 - "CachedAsyncImage"
Cohesion: 0.07
Nodes (18): CoreImage, CoreImage.CIFilterBuiltins, CachedAsyncImage, .body, ImageCache, UIColor, Color, metacriticColor() (+10 more)

### Community 1 - ".makeCase"
Cohesion: 0.14
Nodes (11): ContactShadow, .body, GameBox3DView, GameBoxFactory, SeamStrip, .body, UIColor, .isLight (+3 more)

### Community 2 - "GameStore"
Cohesion: 0.09
Nodes (16): .lockedAchievements, .unlockedAchievements, GameStore, .achievementAlerts, StorageKeys, .averageRating, .backlog, .completedThisYear (+8 more)

### Community 3 - "GoalType"
Cohesion: 0.06
Nodes (33): GoalSuggestion, GoalSuggestions, GoalType, backlogCleared, .description, gamesCompleted, hoursPlayed, .icon (+25 more)

### Community 4 - "TimerManager"
Cohesion: 0.05
Nodes (23): ActivityKit, AppIntents, PlaySessionAttributes, ContentState, .isPaused, PlaySessionControl, TogglePlaySessionIntent, TimerManager (+15 more)

### Community 5 - "UsernameSetupView"
Cohesion: 0.07
Nodes (16): FlowLayout, FlowResult, SearchEmptyStateView, .body, SearchResultRow, .body, SearchView, .body (+8 more)

### Community 6 - "Backend"
Cohesion: 0.11
Nodes (10): Backend, ErrorAnswer, Field, Page, .token, BackendError, .errorDescription, TokenStore (+2 more)

### Community 7 - "ShelfPosterLayout"
Cohesion: 0.12
Nodes (10): ShelfPoster, .body, ShelfPosterLayout, Row, .games, ShelfPosterView, .body, .facts (+2 more)

### Community 8 - "ProfileView.swift"
Cohesion: 0.07
Nodes (34): .preview, GoalNotches, .body, ListDetailViewFromProfile, .body, .gamesInList, ListPreviewCard, .body (+26 more)

### Community 9 - "SpineFace"
Cohesion: 0.16
Nodes (8): .body, .body, SpineFace, Ground, black, nintendoRed, solid, wrap

### Community 10 - "jobs"
Cohesion: 0.15
Nodes (13): name, runs-on, name, runs-on, jobs, archive, build-and-test, server (+5 more)

### Community 11 - "Game"
Cohesion: 0.10
Nodes (25): formatDuration(), Game, .artURL, .coverColor, .daysSinceStarted, .formattedPlayTime, .pegi, PlaySession (+17 more)

### Community 12 - "GameDetailSections.swift"
Cohesion: 0.18
Nodes (13): DetailSectionTitle, .body, GameJournalSection, .body, ReviewSection, .body, .body, StatusStrip (+5 more)

### Community 13 - "CodingKeys"
Cohesion: 0.12
Nodes (17): CodingKeys, completedAt, completion, coverURL, gameId, genres, isFavorite, isSpoiler (+9 more)

### Community 14 - "LibraryView"
Cohesion: 0.05
Nodes (41): EnvironmentValues, ShelfTip, .image, .message, .title, SpinCaseTip, .image, .message (+33 more)

### Community 15 - "IGDBService"
Cohesion: 0.14
Nodes (8): IGDBService, Character, Game, .isConfigured, SearchResult, Cover, StickerArt, IGDBServiceTests

### Community 16 - "UUID"
Cohesion: 0.17
Nodes (7): UUID, .serverId, SocialService, .hasLegacyPrivateChoice, .isSharing, .myId, .body

### Community 17 - "AddPlaySessionView"
Cohesion: 0.07
Nodes (32): AddPlaySessionView, .body, .canSave, .gameHeader, CalendarDayCell, .body, .dayNumber, CustomCalendarView (+24 more)

### Community 18 - "View"
Cohesion: 0.13
Nodes (22): ComparisonCard, .body, ComparisonCover, ComparisonSubRatingRow, .leftIsWinner, .rightIsWinner, ComparisonValueCell, .body (+14 more)

### Community 19 - "OnboardingView"
Cohesion: 0.14
Nodes (19): BigButton, .body, CaseFan, .body, Hint, .body, OnboardingView, .choices (+11 more)

### Community 20 - "RemoteActivity"
Cohesion: 0.11
Nodes (21): NewActivity, RemoteActivity, ActivityRow, .hasReactionBar, .sentenceVerb, .verb, .who, FollowButton (+13 more)

### Community 21 - "SleeveBack"
Cohesion: 0.13
Nodes (17): BackFeature, CaseSleeve, .body, PlaySticker, .body, .shows, SleeveBack, .backdrop (+9 more)

### Community 22 - "GameList"
Cohesion: 0.14
Nodes (16): GameList, .color, AddGameToListView, .availableGames, .body, CreateListView, .body, .isEditing (+8 more)

### Community 23 - "ShelfViews.swift"
Cohesion: 0.10
Nodes (36): CaseCap, CaseCastShadow, .body, CaseContactShadow, .body, CaseFilm, .body, CaseInsert (+28 more)

### Community 24 - "CaseIterable"
Cohesion: 0.07
Nodes (29): LocalizedLabel, DiaryViewMode, calendar, list, SortOption, playtime, priority, rating (+21 more)

### Community 25 - "env"
Cohesion: 0.07
Nodes (26): description, required, env, ARCHIVE_PATH, EXPORT_PATH, KEYCHAIN, KEYCHAIN_PASSWORD, PROJECT (+18 more)

### Community 26 - ".body"
Cohesion: 0.12
Nodes (6): CoreMotion, TiltMotion, .body, SpinState, .body, Observation

### Community 27 - "EditProfileView"
Cohesion: 0.19
Nodes (8): EditProfileView, .body, .trimmedName, GameArtPicker, .body, PlatformChip, .body, .platformIcon

### Community 28 - "GameShareCard"
Cohesion: 0.27
Nodes (5): GameShareCard, .backgroundColor, .body, .textColor, ShareCardView

### Community 29 - "Typography"
Cohesion: 0.20
Nodes (16): Typography, .body, .bodyLarge, .bodyMedium, .caption, .captionMedium, .glyph, .headline (+8 more)

### Community 30 - ".body"
Cohesion: 0.05
Nodes (39): AchievementToast, .body, ContentView, .body, Achievement, .progressPercentage, AchievementCategory, collection (+31 more)

### Community 32 - "GamingPlatform"
Cohesion: 0.15
Nodes (14): GamingPlatform, .accentColor, .color, .description, .icon, .id, playstation, .setupInstructions (+6 more)

### Community 33 - "StickerMaker"
Cohesion: 0.19
Nodes (3): StickerMaker, Cutout, Print

### Community 34 - "PlatformBand"
Cohesion: 0.09
Nodes (19): CaseFront, .insert, .panel, CaseOptics, CasePlastic, CaseSpec, .capHeight, .caseHeight (+11 more)

### Community 35 - "AccountService"
Cohesion: 0.23
Nodes (6): AccountService, AuthAnswer, Availability, .isSignedIn, MailStatus, .usernameHint

### Community 36 - "CodingKeys"
Cohesion: 0.11
Nodes (19): CodingKeys, backgroundImage, backgroundImageAdditional, descriptionRaw, developers, esrbRating, genres, id (+11 more)

### Community 37 - "AuthView"
Cohesion: 0.16
Nodes (10): AuthSecureField, .body, AuthTextField, .body, AuthView, AlertContent, .body, .normalizedUsername (+2 more)

### Community 39 - "Codable"
Cohesion: 0.28
Nodes (16): Combine, RAWGConfig, .apiKey, RAWGDeveloper, RAWGEsrbRating, RAWGGame, RAWGGameDetail, RAWGGameResponse (+8 more)

### Community 40 - "RemoteProfile"
Cohesion: 0.15
Nodes (14): RemoteProfile, BlockedPlayerNotice, .body, BlockedPlayersView, .body, CommentRow, .body, ModerationMenu (+6 more)

### Community 41 - "SocialService.swift"
Cohesion: 0.11
Nodes (16): Block, Follow, NewFollow, RecordId, ReportKind, activity, comment, player (+8 more)

### Community 42 - ".saveUserProfile"
Cohesion: 0.11
Nodes (7): .games, .body, ShowcasePicker, .body, .candidates, .isInLibrary, .signedOut

### Community 44 - "CodingKeys"
Cohesion: 0.10
Nodes (20): CodingKeys, backgroundImage, description, descriptionRaw, developers, esrbRating, genres, id (+12 more)

### Community 45 - ".body"
Cohesion: 0.16
Nodes (12): APIKeyWarningView, .body, BacklogSuggestion, .body, DiscoverView, .body, EndcapFeature, .body (+4 more)

### Community 46 - ".body"
Cohesion: 0.26
Nodes (5): GameDetailView, .body, .hasUnsavedChanges, .isInLibrary, ShotIndex

### Community 48 - "LinkedAccountsView"
Cohesion: 0.16
Nodes (13): AuthenticationServices, AddAllImportedButton, .body, ConnectedAccountCard, .body, LinkedAccountsFilterChip, .body, LinkedAccountsView (+5 more)

### Community 50 - "StatisticsView.swift"
Cohesion: 0.07
Nodes (39): Charts, AdditionalStatsView, .body, .completionRate, ChartContainer, .body, .chartTitle, ChartTypeButton (+31 more)

### Community 51 - "CaseSolid"
Cohesion: 0.20
Nodes (7): CaseMesh, ProfileStep, Stop, CaseSolid, .insertHeight, .panel, .spineRun

### Community 52 - "RecommendationService"
Cohesion: 0.25
Nodes (5): RecommendationService, Access, CodingKeys, accessToken, LibraryChange

### Community 53 - "EmptyState"
Cohesion: 0.16
Nodes (17): CoreText, CardStyle, EmptyState, .body, MetricCard, .body, PillSegmentedControl, .body (+9 more)

### Community 54 - ".body"
Cohesion: 0.17
Nodes (8): AboutView, .body, DataInfoRow, .body, SettingsRow, .body, SettingsView, .body

### Community 55 - "SteamSessionSuggestion"
Cohesion: 0.13
Nodes (7): SteamSessionSuggestion, SteamSync, SteamSyncRules, Plan, .body, .unverifiedSteamId, SteamSyncTests

### Community 56 - ".distinct"
Cohesion: 0.09
Nodes (12): DiscoverCache, .body, LoadingRecommendationsView, .body, RecommendationGameCard, .body, RecommendationSection, RecommendationSectionView (+4 more)

### Community 57 - "SteamService.swift"
Cohesion: 0.14
Nodes (21): SteamAchievement, SteamAchievementInfo, SteamConfig, .isConfigured, SteamGame, .coverURL, .headerURL, .lastPlayedDate (+13 more)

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

### Community 64 - "PlayTimerOverlay"
Cohesion: 0.20
Nodes (7): PlayTimerOverlay, .body, .overlayBackground, .overlayBorder, .stopButton, SessionAccessory, .body

### Community 65 - "screenshots"
Cohesion: 0.09
Nodes (22): RAWG_API_KEY, jobs, screenshots, name, on, pull_request, workflow_dispatch, contents (+14 more)

### Community 66 - "GameboxdWidget.swift"
Cohesion: 0.07
Nodes (30): SharedDataProvider, Keys, Snapshot, WidgetGame, BacklogPickEntry, BacklogPickProvider, BacklogPickWidget, .body (+22 more)

### Community 69 - "Equatable"
Cohesion: 0.20
Nodes (12): PSNGameListResponse, PSNPlayedTitle, Concept, PSNPlayedTitlesResponse, PSNTrophyCounts, .total, PSNTrophyListResponse, Trophy (+4 more)

### Community 70 - "ZoomableImage"
Cohesion: 0.22
Nodes (6): ScreenshotStrip, ScreenshotViewer, .body, SimilarGamesShelf, ZoomableImage, .body

### Community 71 - "CGFloat"
Cohesion: 0.08
Nodes (32): CaseHeader, .body, PEGIBadge, .body, .color, PrintGrain, SpineFont, bigShoulders (+24 more)

### Community 72 - "Decodable"
Cohesion: 0.26
Nodes (7): Empty, Entry, Company, Cover, Named, Recommendations, Pick

### Community 74 - "PlayStationService"
Cohesion: 0.22
Nodes (3): PlayStationService, TokenResponse, PSNProfileResponse

### Community 75 - "makeIsolatedStore"
Cohesion: 0.14
Nodes (3): AccountSpacesTests, makeIsolatedStore(), PSNLibraryTests

### Community 76 - "MoodTag"
Cohesion: 0.15
Nodes (13): MoodTag, addictive, beautiful, challenging, .color, emotional, fun, .icon (+5 more)

### Community 77 - "AboutSection"
Cohesion: 0.24
Nodes (8): AboutSection, .body, .dash, .developer, .release, ExpandableText, .body, .isTruncated

### Community 78 - "OnlineBackup"
Cohesion: 0.19
Nodes (4): OnlineBackup, .isOn, Record, State

### Community 79 - "RemoteComment"
Cohesion: 0.29
Nodes (7): RemoteComment, .author, CommentsView, .body, .composer, .isMyActivity, .shown

### Community 81 - "GameDetailHeader"
Cohesion: 0.13
Nodes (12): PlayDetailsSection, .body, AddToListSheet, .body, GameDetailHeader, .ratingLabel, .subtitle, PlatformPicker (+4 more)

### Community 82 - "AccountError"
Cohesion: 0.22
Nodes (8): AccountError, confirmEmail, .errorDescription, invalidUsername, message, noMailServer, notConfigured, usernameTaken

### Community 83 - "LegalPage"
Cohesion: 0.27
Nodes (9): LegalPage, .id, privacy, Section, .sections, terms, .title, LegalView (+1 more)

### Community 84 - "RatingBar"
Cohesion: 0.20
Nodes (8): .body, PickerSide, .id, left, right, RatingBar, .body, .fraction

### Community 85 - "LinkPlatformSheet"
Cohesion: 0.16
Nodes (4): .body, LinkPlatformSheet, .body, .playStationSignIn

### Community 86 - "ImportedGame"
Cohesion: 0.32
Nodes (7): ImportedGame, .completionPercentage, AllImportedGamesView, .body, .filteredGames, ImportedGameRow, .importedGamesSection

### Community 87 - ".body"
Cohesion: 0.30
Nodes (6): .body, albumEntries(), StickerAlbumSection, .body, StickerAlbumView, .body

### Community 90 - "CodingKeys"
Cohesion: 0.14
Nodes (14): CodingKeys, comments, createdAt, expand, gameCoverURL, gameTitle, id, kind (+6 more)

### Community 91 - "Shelf"
Cohesion: 0.28
Nodes (6): IGDBCatalog, Shelf, newReleases, topRated, trending, upcoming

### Community 92 - "SteamAchievementsSection"
Cohesion: 0.28
Nodes (3): SteamAchievementsSection, .body, SteamSuggestionsBanner

### Community 93 - "BackendConfig"
Cohesion: 0.39
Nodes (4): BackendConfig, .isConfigured, .recommendationsURL, .url

### Community 94 - "Kind"
Cohesion: 0.20
Nodes (10): Kind, mac, mobile, pc, ps4, ps5, switch1, switch2 (+2 more)

### Community 95 - "String"
Cohesion: 0.22
Nodes (4): PSNGameTitle, PSNLibrary, PSNUserProfileResponse, Avatar

### Community 96 - "Kind"
Cohesion: 0.25
Nodes (8): Kind, added, completed, platinum, played, rated, reviewed, .verb

### Community 97 - "NotificationsSettingsView"
Cohesion: 0.33
Nodes (4): NotificationsSettingsView, .body, .notificationStatusColor, .notificationStatusText

### Community 98 - "StarRow"
Cohesion: 0.08
Nodes (19): CompactGameCard, .body, GameCard, .body, StarRating, .body, .shown, .step (+11 more)

### Community 99 - "StudioBackdrop"
Cohesion: 0.25
Nodes (3): HapticManager, StudioBackdrop, .body

### Community 100 - "BacklogPriority"
Cohesion: 0.20
Nodes (10): BacklogPriority, .color, high, .icon, .label, low, medium, .sortOrder (+2 more)

### Community 101 - "GameStatus"
Cohesion: 0.10
Nodes (17): GameDifficulty, custom, easy, hard, normal, veryHard, GameStatus, .color (+9 more)

### Community 105 - "RemoteLibraryGame"
Cohesion: 0.10
Nodes (7): LibrarySync, LibraryChange, RemoteLibraryGame, .asGame, .gameStatus, .id, LibrarySyncTests

### Community 106 - "String"
Cohesion: 0.20
Nodes (4): SocialView, .body, .content, .playersList

### Community 107 - "CodingKeys"
Cohesion: 0.25
Nodes (8): CodingKeys, avatarURL, bio, displayName, id, isPublic, steamId, username

### Community 108 - "ci.yml"
Cohesion: 0.20
Nodes (9): concurrency, cancel-in-progress, group, name, on, pull_request, push, branches (+1 more)

### Community 109 - "CodingKey"
Cohesion: 0.15
Nodes (12): CodingKeys, displayName, username, CodingKeys, user, CodingKeys, activityId, createdAt (+4 more)

### Community 111 - "iCloudSyncView"
Cohesion: 0.19
Nodes (9): iCloudSyncView, .body, SyncStatus, .color, error, .icon, idle, success (+1 more)

### Community 112 - "Reactions"
Cohesion: 0.23
Nodes (4): Reactions, DemoFeedView, .body, ReactionsTests

### Community 115 - "CodingKeys"
Cohesion: 0.50
Nodes (4): CodingKeys, accountId, earnedTrophies, trophyLevel

### Community 116 - "Kwestd"
Cohesion: 0.22
Nodes (8): Credits, Getting started, Kwestd, Project status, Project structure, Recommendations (optional), Sending a build to TestFlight, What it does

### Community 118 - "ProfileSection"
Cohesion: 0.29
Nodes (7): ProfileSection, .icon, .id, lists, stickers, .title, year

### Community 120 - "FrontPrint"
Cohesion: 0.43
Nodes (4): FrontPrint, .body, BlankFront, .body

### Community 121 - "steps"
Cohesion: 0.39
Nodes (9): steps, steps, steps, if, name, run, uses, working-directory (+1 more)

### Community 122 - "Foundation"
Cohesion: 0.14
Nodes (5): CryptoKit, Foundation, AppInfo, .version, Locale

### Community 125 - "PlayStationServiceError"
Cohesion: 0.20
Nodes (9): PlayStationServiceError, decodingError, .errorDescription, invalidNPSSO, networkError, notSignedIn, rateLimited, signInFailed (+1 more)

### Community 126 - "Barcode"
Cohesion: 0.67
Nodes (3): Barcode, .body, .smallPrint

### Community 127 - ".swiftlint.yml"
Cohesion: 0.40
Nodes (4): disabled_rules, excluded, included, opt_in_rules

### Community 129 - ".body"
Cohesion: 0.47
Nodes (3): MainTabView, .body, SessionAccessoryModifier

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

### Community 144 - "PlankTop"
Cohesion: 0.40
Nodes (4): PlankTop, .body, ShelfPlank, .body

### Community 149 - ".score"
Cohesion: 0.29
Nodes (4): DS, Colors, Radius, Spacing

### Community 150 - "with"
Cohesion: 0.50
Nodes (4): with, name, path, retention-days

### Community 152 - "Step"
Cohesion: 0.40
Nodes (5): Step, done, pick, status, welcome

## Knowledge Gaps
- **493 isolated node(s):** `id`, `username`, `bio`, `displayName`, `avatarURL` (+488 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 845 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **34 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `GameStore` connect `GameStore` to `GoalType`, `UsernameSetupView`, `ProfileView.swift`, `Game`, `LibraryView`, `UUID`, `AddPlaySessionView`, `GameList`, `.body`, `DemoShelf`, `GamingPlatform`, `.saveUserProfile`, `.body`, `.body`, `.saveGames`, `LinkedAccountsView`, `FileStore`, `StatisticsView.swift`, `SteamSessionSuggestion`, `.distinct`, `GameStoreTests`, `Sticker`, `GameboxdWidget.swift`, `SwiftUI`, `makeIsolatedStore`, `OnlineBackup`, `LinkPlatformSheet`, `ImportedGame`, `.body`, `FileStoreTests`, `.saveGameLists`, `GameboxdApp`, `RemoteLibraryGame`, `iCloudSyncView`, `BackupContent`, `.refreshRecommendations`, `Foundation`, `.applySteamSync`, `ExportData`?**
  _High betweenness centrality (0.115) - this node is a cross-community bridge._
- **Are the 38 inferred relationships involving `GameStore` (e.g. with `.body` and `.recentlyUnlocked`) actually correct?**
  _`GameStore` has 38 INFERRED edges - model-reasoned connections that need verification._
- **What connects `id`, `username`, `bio` to the rest of the system?**
  _493 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `CachedAsyncImage` be split into smaller, more focused modules?**
  _Cohesion score 0.06639839034205232 - nodes in this community are weakly interconnected._
- **Why does `Game` connect `Game` to `.makeCase`, `GameStore`, `UsernameSetupView`, `ShelfPosterLayout`, `LibraryView`, `UUID`, `AddPlaySessionView`, `OnboardingView`, `SleeveBack`, `GameList`, `ShelfViews.swift`, `GameShareCard`, `Codable`, `.saveUserProfile`, `.earned`, `.body`, `.body`, `StatisticsView.swift`, `.distinct`, `MoodTag`, `AboutSection`, `StickerService`, `GameDetailHeader`, `StarRow`, `BacklogPriority`, `GameStatus`, `RemoteLibraryGame`, `.refreshRecommendations`, `.applySteamSync`?**
  _High betweenness centrality (0.100) - this node is a cross-community bridge._
- **Are the 48 inferred relationships involving `Game` (e.g. with `.earned()` and `.push()`) actually correct?**
  _`Game` has 48 INFERRED edges - model-reasoned connections that need verification._
- **Should `.makeCase` be split into smaller, more focused modules?**
  _Cohesion score 0.14245014245014245 - nodes in this community are weakly interconnected._