# Graph Report - Gameboxd  (2026-12-24)

## Corpus Check
- 127 files · ~108,186 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 22 file(s) not represented in the graph (top: .ttf 5, .plist 3, .xcstrings 3)

## Summary
- 2712 nodes · 6408 edges · 146 communities (111 shown, 35 thin omitted)
- Extraction: 89% EXTRACTED · 11% INFERRED · 0% AMBIGUOUS · INFERRED: 730 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `eefcbe32`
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
- steps
- Game
- GameDetailSections.swift
- CodingKeys
- LibraryView
- IGDBService
- UUID
- DiaryView.swift
- View
- OnboardingView
- SocialView
- SleeveBack
- GameList
- ShelfViews.swift
- BacklogPriority
- env
- PlaySessionLiveActivity.swift
- UserProfile
- GameShareCard
- Typography
- Achievement
- DemoShelf
- GamingPlatform
- StickerMaker
- EmptyState
- AccountService
- CodingKeys
- AuthView
- RAWGService
- Codable
- RemoteComment
- Decodable
- RemoteActivity
- .earned
- CodingKeys
- .body
- GameDetailView
- ModerationMenu
- ImportedGame
- FileStore
- StatisticsView.swift
- PlankTop
- SpineFont
- ShelfTip
- SwiftUI
- Plan
- UIKit
- SteamService.swift
- StickerView
- PlayTimerOverlay
- LinkedAccountsView.swift
- SecurityManager
- lib.js
- Sticker
- ComparisonSubRatingRow
- screenshots
- GameboxdWidget.swift
- Gameboxd
- .url
- PlayStationService.swift
- Game
- CGFloat
- AboutSection
- SwiftUI
- .saveGames
- makeIsolatedStore
- MoodTag
- RemoteProfile
- OnlineBackup
- SteamAchievementsSection
- StickerService
- GameDetailHeader
- AccountError
- StarRow
- PlatformBand
- LinkPlatformSheet
- .refreshPlayStationGames
- .stickers
- FileStoreTests
- .saveGameLists
- CodingKeys
- GameDifficulty
- LibrarySyncTests
- LibrarySync
- Kind
- String
- .body
- NotificationsSettingsView
- StarRow
- PlaySessionActivity.swift
- GameStatus
- GameboxdApp
- Section
- PSNTokenStore
- BackupContent
- Kind
- CodingKeys
- .body
- CodingKey
- BackendDecodingTests
- iCloudSyncView
- Reactions
- ShareSheet
- StudioBackdrop
- CodingKeys
- StudioMark
- .score
- PlayStationService
- Barcode
- LinkedAccountsView
- Foundation
- 4_half_stars.js
- RemoteLibraryGame
- PlayStationServiceError
- PlaySessionAttributes
- .swiftlint.yml
- AppInfo.swift
- StarsTests
- SteamServiceError
- Decodable
- .stop
- SortOption
- CLAUDE.md
- start.sh
- AccountSpacesTests
- Kwestd
- 5_reactions.js
- UsernameStatus
- RemoteCover
- .pick

## God Nodes (most connected - your core abstractions)
1. `GameStore` - 205 edges
2. `Game` - 70 edges
3. `SocialService` - 46 edges
4. `GameStatus` - 43 edges
5. `PlatformBand` - 41 edges
6. `CachedAsyncImage` - 39 edges
7. `PlaySession` - 38 edges
8. `ImportedGame` - 33 edges
9. `GameList` - 32 edges
10. `RemoteLibraryGame` - 31 edges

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

## Communities (146 total, 35 thin omitted)

### Community 0 - "CachedAsyncImage"
Cohesion: 0.07
Nodes (16): CoreImage, CoreImage.CIFilterBuiltins, CachedAsyncImage, .body, ImageCache, UIColor, Color, metacriticColor() (+8 more)

### Community 1 - ".makeCase"
Cohesion: 0.05
Nodes (25): CoreMotion, TiltMotion, CaseMesh, ProfileStep, Stop, CaseSolid, .insertHeight, .panel (+17 more)

### Community 2 - "GameStore"
Cohesion: 0.08
Nodes (17): .lockedAchievements, .unlockedAchievements, GameStore, .achievementAlerts, StorageKeys, .averageRating, .backlog, .completedThisYear (+9 more)

### Community 3 - "GoalType"
Cohesion: 0.06
Nodes (33): GoalSuggestion, GoalSuggestions, GoalType, backlogCleared, .description, gamesCompleted, hoursPlayed, .icon (+25 more)

### Community 4 - "TimerManager"
Cohesion: 0.18
Nodes (6): TimerManager, .activityState, .elapsedMinutes, .formattedTime, SavedSession, .pauseResumeButton

### Community 5 - "UsernameSetupView"
Cohesion: 0.07
Nodes (14): FlowLayout, FlowResult, SearchEmptyStateView, .body, SearchResultRow, SearchView, .isPending, .query (+6 more)

### Community 6 - "Backend"
Cohesion: 0.10
Nodes (10): Backend, Page, .token, BackendConfig, .isConfigured, .url, BackendError, .errorDescription (+2 more)

### Community 7 - "ShelfPosterLayout"
Cohesion: 0.06
Nodes (23): CaseFront, .insert, .panel, CaseOptics, CasePlastic, CaseSpec, PlatformBand.Kind, .isDVD (+15 more)

### Community 8 - "ProfileView.swift"
Cohesion: 0.07
Nodes (32): .preview, GoalNotches, .body, ListDetailViewFromProfile, .body, .gamesInList, ListPreviewCard, .body (+24 more)

### Community 9 - "SpineFace"
Cohesion: 0.16
Nodes (9): SpineArt, .cost, .body, SpineFace, Ground, black, nintendoRed, solid (+1 more)

### Community 10 - "steps"
Cohesion: 0.06
Nodes (40): name, runs-on, steps, concurrency, cancel-in-progress, group, jobs, build-and-test (+32 more)

### Community 11 - "Game"
Cohesion: 0.11
Nodes (25): formatDuration(), Game, .artURL, .coverColor, .daysSinceStarted, .formattedPlayTime, .pegi, PlaySession (+17 more)

### Community 12 - "GameDetailSections.swift"
Cohesion: 0.10
Nodes (22): DetailSectionTitle, .body, GameJournalSection, .body, PlayDetailsSection, .body, ReviewSection, .body (+14 more)

### Community 13 - "CodingKeys"
Cohesion: 0.12
Nodes (16): CodingKeys, completedAt, coverURL, gameId, genres, isFavorite, isSpoiler, platform (+8 more)

### Community 14 - "LibraryView"
Cohesion: 0.08
Nodes (31): PressableCardStyle, AdvancedFiltersSheet, .body, EmptyStateView, .body, .emptyMessage, FilterButton, .body (+23 more)

### Community 15 - "IGDBService"
Cohesion: 0.14
Nodes (8): IGDBService, Character, Game, .isConfigured, SearchResult, Cover, StickerArt, IGDBServiceTests

### Community 16 - "UUID"
Cohesion: 0.11
Nodes (15): UUID, .serverId, Block, Follow, NewFollow, RecordId, SocialService, .hasLegacyPrivateChoice (+7 more)

### Community 17 - "DiaryView.swift"
Cohesion: 0.06
Nodes (33): SteamSuggestionsBanner, AddPlaySessionView, .body, .canSave, .gameHeader, CalendarDayCell, .body, .dayNumber (+25 more)

### Community 18 - "View"
Cohesion: 0.15
Nodes (19): ComparisonCard, .body, ComparisonCover, ComparisonValueCell, .body, GameComparisonView, .body, .bothSelected (+11 more)

### Community 19 - "OnboardingView"
Cohesion: 0.11
Nodes (24): BigButton, .body, CaseFan, .body, Hint, .body, OnboardingView, .choices (+16 more)

### Community 20 - "SocialView"
Cohesion: 0.13
Nodes (13): .body, FollowButton, NowPlayingStrip, .body, PlayerAvatar, .body, .color, PlayerLibrarySection (+5 more)

### Community 21 - "SleeveBack"
Cohesion: 0.15
Nodes (16): BackFeature, CaseSleeve, .body, PlaySticker, .body, .shows, SleeveBack, .backdrop (+8 more)

### Community 22 - "GameList"
Cohesion: 0.11
Nodes (16): GameList, .color, ExportData, AddGameToListView, .availableGames, .body, CreateListView, .body (+8 more)

### Community 23 - "ShelfViews.swift"
Cohesion: 0.17
Nodes (21): BlankFront, CaseCap, CaseCastShadow, .body, CaseContactShadow, .body, CaseFilm, .body (+13 more)

### Community 24 - "BacklogPriority"
Cohesion: 0.06
Nodes (36): BacklogPriority, .color, high, .icon, .label, low, medium, .sortOrder (+28 more)

### Community 25 - "env"
Cohesion: 0.07
Nodes (26): description, required, env, ARCHIVE_PATH, EXPORT_PATH, KEYCHAIN, KEYCHAIN_PASSWORD, PROJECT (+18 more)

### Community 26 - "PlaySessionLiveActivity.swift"
Cohesion: 0.14
Nodes (9): ActivityKit, Color, LockScreenView, .body, PauseButton, PlaySessionLiveActivity, .body, SessionTimeText (+1 more)

### Community 27 - "UserProfile"
Cohesion: 0.19
Nodes (8): EditProfileView, .body, .trimmedName, GameArtPicker, .body, PlatformChip, .body, .platformIcon

### Community 28 - "GameShareCard"
Cohesion: 0.25
Nodes (6): GameShareCard, .backgroundColor, .body, .textColor, ShareCardView, .body

### Community 29 - "Typography"
Cohesion: 0.20
Nodes (16): Typography, .body, .bodyLarge, .bodyMedium, .caption, .captionMedium, .glyph, .headline (+8 more)

### Community 30 - "Achievement"
Cohesion: 0.06
Nodes (39): AchievementToast, .body, ContentView, .body, Achievement, .progressPercentage, AchievementCategory, collection (+31 more)

### Community 31 - "DemoShelf"
Cohesion: 0.24
Nodes (3): DemoFeedView, .body, DemoShelf

### Community 32 - "GamingPlatform"
Cohesion: 0.15
Nodes (14): GamingPlatform, .accentColor, .color, .description, .icon, .id, playstation, .setupInstructions (+6 more)

### Community 33 - "StickerMaker"
Cohesion: 0.19
Nodes (3): StickerMaker, Cutout, Print

### Community 34 - "EmptyState"
Cohesion: 0.12
Nodes (18): CoreText, Font.TextStyle, .uiKit, MetricCard, .body, PillSegmentedControl, .body, PrimaryButton (+10 more)

### Community 35 - "AccountService"
Cohesion: 0.23
Nodes (6): AccountService, AuthAnswer, Availability, .isSignedIn, MailStatus, .usernameHint

### Community 36 - "CodingKeys"
Cohesion: 0.11
Nodes (19): CodingKeys, backgroundImage, backgroundImageAdditional, descriptionRaw, developers, esrbRating, genres, id (+11 more)

### Community 37 - "AuthView"
Cohesion: 0.15
Nodes (10): .isSharing, AuthSecureField, .body, AuthTextField, .body, AuthView, AlertContent, .body (+2 more)

### Community 38 - "RAWGService"
Cohesion: 0.16
Nodes (7): Shelf, newReleases, topRated, trending, upcoming, RAWGService, .hasValidAPIKey

### Community 39 - "Codable"
Cohesion: 0.28
Nodes (16): Combine, RAWGConfig, .apiKey, RAWGDeveloper, RAWGEsrbRating, RAWGGame, RAWGGameDetail, RAWGGameResponse (+8 more)

### Community 40 - "RemoteComment"
Cohesion: 0.20
Nodes (8): RemoteComment, .author, CommentRow, CommentsView, .body, .composer, .isMyActivity, .shown

### Community 41 - "Decodable"
Cohesion: 0.29
Nodes (5): IGDBCatalog, Entry, Company, Cover, Named

### Community 42 - "RemoteActivity"
Cohesion: 0.11
Nodes (18): NewActivity, RemoteActivity, Author, CodingKeys, displayName, username, Expand, EmptyState (+10 more)

### Community 44 - "CodingKeys"
Cohesion: 0.10
Nodes (20): CodingKeys, backgroundImage, description, descriptionRaw, developers, esrbRating, genres, id (+12 more)

### Community 45 - ".body"
Cohesion: 0.06
Nodes (23): DiscoverCache, APIKeyWarningView, .body, BacklogSuggestion, DiscoverView, .body, EndcapFeature, StoreShelf (+15 more)

### Community 46 - "GameDetailView"
Cohesion: 0.20
Nodes (9): FaceOutCase, .body, .body, .shelf, .body, GameDetailView, .hasUnsavedChanges, .body (+1 more)

### Community 47 - "ModerationMenu"
Cohesion: 0.14
Nodes (13): ReportKind, activity, comment, player, ReportReason, harassment, hate, .label (+5 more)

### Community 48 - "ImportedGame"
Cohesion: 0.32
Nodes (7): ImportedGame, .completionPercentage, AllImportedGamesView, .body, .filteredGames, ImportedGameRow, .importedGamesSection

### Community 50 - "StatisticsView.swift"
Cohesion: 0.07
Nodes (39): Charts, AdditionalStatsView, .body, .completionRate, ChartContainer, .body, .chartTitle, ChartTypeButton (+31 more)

### Community 51 - "PlankTop"
Cohesion: 0.40
Nodes (4): PlankTop, .body, ShelfPlank, .body

### Community 52 - "SpineFont"
Cohesion: 0.19
Nodes (10): SpineFont, bigShoulders, compressed, futura, helvetica, Lines, nintendo, .tracking (+2 more)

### Community 53 - "ShelfTip"
Cohesion: 0.16
Nodes (9): EnvironmentValues, ShelfTip, .image, .message, .title, SpinCaseTip, .image, .message (+1 more)

### Community 54 - "SwiftUI"
Cohesion: 0.18
Nodes (10): AboutView, .body, AppIconPickerView, .body, DataInfoRow, .body, SettingsRow, .body (+2 more)

### Community 55 - "Plan"
Cohesion: 0.13
Nodes (7): SteamSessionSuggestion, SteamSync, SteamSyncRules, Plan, .body, .unverifiedSteamId, SteamSyncTests

### Community 57 - "SteamService.swift"
Cohesion: 0.14
Nodes (21): SteamAchievement, SteamAchievementInfo, SteamConfig, .isConfigured, SteamGame, .coverURL, .headerURL, .lastPlayedDate (+13 more)

### Community 58 - "StickerView"
Cohesion: 0.14
Nodes (10): CopiedBadge, .body, copyPNG(), HoloSheen, LockedStickerSlot, .body, StickerView, .art (+2 more)

### Community 59 - "PlayTimerOverlay"
Cohesion: 0.20
Nodes (7): PlayTimerOverlay, .body, .overlayBackground, .overlayBorder, .stopButton, SessionAccessory, .body

### Community 60 - "LinkedAccountsView.swift"
Cohesion: 0.19
Nodes (10): AuthenticationServices, AddAllImportedButton, .body, ConnectedAccountCard, .body, LinkedAccountsFilterChip, .body, .availablePlatformsSection (+2 more)

### Community 61 - "SecurityManager"
Cohesion: 0.19
Nodes (4): SecurityManager, .isFormValid, SecurityManagerTests, Under the hood

### Community 62 - "lib.js"
Cohesion: 0.21
Nodes (13): baseURL(), callbackURL(), env(), igdb(), igdbToken(), LIBRARY_FIELDS, makeState(), query() (+5 more)

### Community 63 - "Sticker"
Cohesion: 0.13
Nodes (12): Sticker, .hasArt, .isHolo, .isOutOfArt, Reason, completed, .isPlaytime, .label (+4 more)

### Community 64 - "ComparisonSubRatingRow"
Cohesion: 0.17
Nodes (11): ComparisonSubRatingRow, .body, .leftIsWinner, .rightIsWinner, PickerSide, .id, left, right (+3 more)

### Community 65 - "screenshots"
Cohesion: 0.09
Nodes (22): RAWG_API_KEY, jobs, screenshots, name, on, pull_request, workflow_dispatch, contents (+14 more)

### Community 66 - "GameboxdWidget.swift"
Cohesion: 0.07
Nodes (31): completion, SharedDataProvider, Keys, Snapshot, WidgetGame, BacklogPickEntry, BacklogPickProvider, BacklogPickWidget (+23 more)

### Community 69 - "PlayStationService.swift"
Cohesion: 0.25
Nodes (8): PSNGameListResponse, PSNPlayedTitle, Concept, PSNPlayedTitlesResponse, PSNTrophyCounts, .total, PSNTrophySummaryResponse, Security

### Community 70 - "Game"
Cohesion: 0.20
Nodes (4): .games, ShowcasePicker, .body, .candidates

### Community 71 - "CGFloat"
Cohesion: 0.15
Nodes (14): CaseHeader, .body, PEGIBadge, .body, .color, PrintGrain, SpineHeader, .body (+6 more)

### Community 72 - "AboutSection"
Cohesion: 0.22
Nodes (8): AboutSection, .body, .dash, .developer, .release, ExpandableText, .body, .isTruncated

### Community 75 - "makeIsolatedStore"
Cohesion: 0.12
Nodes (3): GameStoreTests, makeIsolatedStore(), PSNLibraryTests

### Community 76 - "MoodTag"
Cohesion: 0.15
Nodes (13): MoodTag, addictive, beautiful, challenging, .color, emotional, fun, .icon (+5 more)

### Community 77 - "RemoteProfile"
Cohesion: 0.28
Nodes (8): RemoteProfile, BlockedPlayerNotice, .body, BlockedPlayersView, .body, ReactionBar, .body, UnblockButton

### Community 78 - "OnlineBackup"
Cohesion: 0.22
Nodes (4): OnlineBackup, .isOn, Record, State

### Community 81 - "GameDetailHeader"
Cohesion: 0.13
Nodes (12): AddToListSheet, .body, GameDetailHeader, .ratingLabel, .subtitle, ShotIndex, PlatformPicker, .band (+4 more)

### Community 82 - "AccountError"
Cohesion: 0.22
Nodes (8): AccountError, confirmEmail, .errorDescription, invalidUsername, message, noMailServer, notConfigured, usernameTaken

### Community 83 - "StarRow"
Cohesion: 0.19
Nodes (9): TagPill, .body, CompactGameCard, .body, GameCard, .body, StarRow, .body (+1 more)

### Community 84 - "PlatformBand"
Cohesion: 0.22
Nodes (8): .capHeight, .caseHeight, .spineCorner, .spineWidth, FrontPrint, .body, PlatformBand, .body

### Community 85 - "LinkPlatformSheet"
Cohesion: 0.25
Nodes (3): LinkPlatformSheet, .body, .playStationSignIn

### Community 87 - ".stickers"
Cohesion: 0.30
Nodes (6): .body, albumEntries(), StickerAlbumSection, .body, StickerAlbumView, .body

### Community 88 - "FileStoreTests"
Cohesion: 0.13
Nodes (3): GameboxdApp, .body, FileStoreTests

### Community 90 - "CodingKeys"
Cohesion: 0.14
Nodes (14): CodingKeys, comments, createdAt, expand, gameCoverURL, gameTitle, id, kind (+6 more)

### Community 91 - "GameDifficulty"
Cohesion: 0.17
Nodes (8): GameDifficulty, custom, easy, hard, normal, veryHard, AppLocaleTests, .isFrench

### Community 94 - "Kind"
Cohesion: 0.20
Nodes (10): Kind, mac, mobile, pc, ps4, ps5, switch1, switch2 (+2 more)

### Community 95 - "String"
Cohesion: 0.23
Nodes (4): PSNGameTitle, PSNLibrary, PSNUserProfileResponse, Avatar

### Community 96 - ".body"
Cohesion: 0.22
Nodes (7): DiaryView, MainTabView, .body, SessionAccessoryModifier, Tab, feed, players

### Community 97 - "NotificationsSettingsView"
Cohesion: 0.33
Nodes (4): NotificationsSettingsView, .body, .notificationStatusColor, .notificationStatusText

### Community 98 - "StarRow"
Cohesion: 0.19
Nodes (6): StarRating, .body, .shown, .step, .body, Stars

### Community 99 - "PlaySessionActivity.swift"
Cohesion: 0.22
Nodes (4): AppIntents, PlaySessionControl, TogglePlaySessionIntent, .body

### Community 101 - "GameStatus"
Cohesion: 0.17
Nodes (10): GameStatus, .color, completed, .icon, none, platinum, playing, shelved (+2 more)

### Community 103 - "Section"
Cohesion: 0.16
Nodes (12): GameSpine, Shelf, ShelfLabel, .body, ShelfLibrary, .body, Section, .sections (+4 more)

### Community 105 - "BackupContent"
Cohesion: 0.27
Nodes (3): CryptoKit, BackupContent, OnlineBackupTests

### Community 106 - "Kind"
Cohesion: 0.25
Nodes (8): Kind, added, completed, platinum, played, rated, reviewed, .verb

### Community 107 - "CodingKeys"
Cohesion: 0.25
Nodes (8): CodingKeys, avatarURL, bio, displayName, id, isPublic, steamId, username

### Community 109 - "CodingKey"
Cohesion: 0.20
Nodes (9): CodingKeys, user, CodingKeys, activityId, createdAt, expand, id, text (+1 more)

### Community 111 - "iCloudSyncView"
Cohesion: 0.17
Nodes (9): iCloudSyncView, .body, SyncStatus, .color, error, .icon, idle, success (+1 more)

### Community 115 - "CodingKeys"
Cohesion: 0.50
Nodes (4): CodingKeys, accountId, earnedTrophies, trophyLevel

### Community 116 - "StudioMark"
Cohesion: 0.22
Nodes (8): StudioMark, .body, .nintendo, Style, name, nintendo, playstationStudios, xboxGameStudios

### Community 117 - ".score"
Cohesion: 0.29
Nodes (4): DS, Colors, Radius, Spacing

### Community 118 - "PlayStationService"
Cohesion: 0.15
Nodes (4): PlayStationConfig, .signInURL, PlayStationService, PSNProfileResponse

### Community 120 - "Barcode"
Cohesion: 0.67
Nodes (3): Barcode, .body, .smallPrint

### Community 121 - "LinkedAccountsView"
Cohesion: 0.28
Nodes (4): LinkedAccountsView, .body, .connectedAccountsSection, .headerSection

### Community 124 - "RemoteLibraryGame"
Cohesion: 0.32
Nodes (3): RemoteLibraryGame, .asGame, .id

### Community 125 - "PlayStationServiceError"
Cohesion: 0.20
Nodes (9): PlayStationServiceError, decodingError, .errorDescription, invalidNPSSO, networkError, notSignedIn, rateLimited, signInFailed (+1 more)

### Community 126 - "PlaySessionAttributes"
Cohesion: 0.25
Nodes (3): PlaySessionAttributes, ContentState, .isPaused

### Community 127 - ".swiftlint.yml"
Cohesion: 0.40
Nodes (4): disabled_rules, excluded, included, opt_in_rules

### Community 130 - "SteamServiceError"
Cohesion: 0.22
Nodes (9): SteamServiceError, decodingError, .errorDescription, invalidSteamId, networkError, noGamesFound, notConfigured, profilePrivate (+1 more)

### Community 131 - "Decodable"
Cohesion: 0.38
Nodes (6): Empty, ErrorAnswer, Field, TokenResponse, PSNTrophyListResponse, Trophy

### Community 134 - "SortOption"
Cohesion: 0.29
Nodes (7): SortOption, playtime, priority, rating, recent, title, year

### Community 140 - "Kwestd"
Cohesion: 0.29
Nodes (6): Credits, Getting started, Kwestd, Project status, Project structure, What it does

### Community 141 - "5_reactions.js"
Cohesion: 0.38
Nodes (3): didNotBlockMe(), notBlocked(), visible()

### Community 143 - "UsernameStatus"
Cohesion: 0.40
Nodes (5): UsernameStatus, available, checking, taken, unknown

### Community 144 - "RemoteCover"
Cohesion: 0.40
Nodes (5): .body, RemoteCover, .body, RemoteGameSheet, .body

## Knowledge Gaps
- **484 isolated node(s):** `.body`, `played`, `completed`, `platinum`, `rated` (+479 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 819 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **35 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `GameStore` connect `GameStore` to `GoalType`, `ProfileView.swift`, `Game`, `GameDetailSections.swift`, `LibraryView`, `UUID`, `DiaryView.swift`, `GameList`, `Achievement`, `GamingPlatform`, `.body`, `GameDetailView`, `ImportedGame`, `FileStore`, `StatisticsView.swift`, `Plan`, `LinkedAccountsView.swift`, `Sticker`, `GameboxdWidget.swift`, `Game`, `SwiftUI`, `.saveGames`, `makeIsolatedStore`, `OnlineBackup`, `LinkPlatformSheet`, `.refreshPlayStationGames`, `.stickers`, `FileStoreTests`, `.saveGameLists`, `LibrarySync`, `GameStatus`, `BackupContent`, `iCloudSyncView`, `LinkedAccountsView`, `.checkAchievements`?**
  _High betweenness centrality (0.156) - this node is a cross-community bridge._
- **Are the 38 inferred relationships involving `GameStore` (e.g. with `.body` and `.recentlyUnlocked`) actually correct?**
  _`GameStore` has 38 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.body`, `played`, `completed` to the rest of the system?**
  _484 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `CachedAsyncImage` be split into smaller, more focused modules?**
  _Cohesion score 0.06649616368286446 - nodes in this community are weakly interconnected._
- **Why does `Game` connect `Game` to `CachedAsyncImage`, `.makeCase`, `GameStore`, `ShelfPosterLayout`, `GameDetailSections.swift`, `LibraryView`, `UUID`, `DiaryView.swift`, `OnboardingView`, `SleeveBack`, `GameList`, `ShelfViews.swift`, `BacklogPriority`, `GameShareCard`, `Codable`, `.earned`, `.body`, `GameDetailView`, `StatisticsView.swift`, `AboutSection`, `.saveGames`, `MoodTag`, `StickerService`, `.refreshPlayStationGames`, `GameDifficulty`, `LibrarySyncTests`, `LibrarySync`, `GameStatus`, `Section`, `StarsTests`?**
  _High betweenness centrality (0.091) - this node is a cross-community bridge._
- **Are the 46 inferred relationships involving `Game` (e.g. with `.earned()` and `.push()`) actually correct?**
  _`Game` has 46 INFERRED edges - model-reasoned connections that need verification._
- **Should `.makeCase` be split into smaller, more focused modules?**
  _Cohesion score 0.053208137715179966 - nodes in this community are weakly interconnected._