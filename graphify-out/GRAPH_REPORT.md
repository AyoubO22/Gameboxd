# Graph Report - Gameboxd  (2026-12-24)

## Corpus Check
- 130 files · ~109,956 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 23 file(s) not represented in the graph (top: .ttf 5, .plist 3, .xcstrings 3)

## Summary
- 2741 nodes · 6449 edges · 152 communities (117 shown, 35 thin omitted)
- Extraction: 89% EXTRACTED · 11% INFERRED · 0% AMBIGUOUS · INFERRED: 732 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `c0f39a79`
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
- .body
- IGDBService
- SocialService
- DiaryView.swift
- View
- OnboardingView
- RemoteProfile
- SleeveBack
- GameList
- ShelfViews.swift
- BacklogPriority
- env
- PlaySessionLiveActivity.swift
- UserProfile
- GameShareCard
- Typography
- .body
- DemoShelf
- GamingPlatform
- StickerMaker
- CaseFront
- AccountService
- CodingKeys
- AuthView
- RAWGService
- Codable
- RemoteComment
- Decodable
- Kind
- .earned
- CodingKeys
- .body
- GameDetailView
- ModerationMenu
- ImportedGame
- FileStore
- StatisticsView.swift
- YearlyGoalWidgetView
- SharedDataProvider
- EmptyState
- SwiftUI
- Plan
- StudioBackdrop
- SteamService.swift
- StickerView
- GameStoreTests
- .signIn
- CaseSolid
- lib.js
- Sticker
- ComparisonSubRatingRow
- screenshots
- GameboxdWidget.swift
- Gameboxd
- LinkedAccount
- PlayStationService.swift
- .saveUserProfile
- CGFloat
- AboutSection
- SwiftUI
- String
- makeIsolatedStore
- MoodTag
- String
- OnlineBackup
- AchievementCategory
- StickerService
- GameDetailHeader
- AccountError
- LegalPage
- ShelfTip
- LinkPlatformSheet
- DiscoverCache
- .stickers
- FileStoreTests
- .saveGameLists
- CodingKeys
- GameDifficulty
- SpinState
- LibraryView
- Kind
- String
- LibrarySyncTests
- NotificationsSettingsView
- StarRow
- CurrentGameWidgetView
- BacklogPriority
- GameStatus
- GameboxdApp
- PressableCardStyle
- PSNTokenStore
- RemoteLibraryGame
- BackendConfig
- CodingKeys
- ci.yml
- CodingKey
- XCTestCase
- iCloudSyncView
- .publish
- ShareSheet
- TiltMotion
- CodingKeys
- LibrarySync
- .init
- SteamAchievementsSection
- BacklogPickWidgetView
- steps
- Foundation
- 4_half_stars.js
- screenshots-from-log.sh
- PlayStationServiceError
- PlaySessionAttributes
- .swiftlint.yml
- StarsTests
- SteamServiceError
- check-archive.py
- smoke-test.sh script
- GameCard
- CLAUDE.md
- start.sh
- SortOption
- AccountSpacesTests
- 5_reactions.js
- check-translations.py
- Barcode
- PlankTop
- ViewStyle
- CustomTagsView
- ExportData
- AvatarKind
- .score
- with
- Font.TextStyle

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

## Communities (152 total, 35 thin omitted)

### Community 0 - "CachedAsyncImage"
Cohesion: 0.07
Nodes (16): CoreImage, CoreImage.CIFilterBuiltins, CachedAsyncImage, .body, ImageCache, UIColor, Color, metacriticColor() (+8 more)

### Community 1 - ".makeCase"
Cohesion: 0.14
Nodes (12): ContactShadow, .body, GameBox3DView, .body, GameBoxFactory, SeamStrip, .body, UIColor (+4 more)

### Community 2 - "GameStore"
Cohesion: 0.07
Nodes (17): .lockedAchievements, .unlockedAchievements, GameStore, .achievementAlerts, StorageKeys, .averageRating, .backlog, .completedThisYear (+9 more)

### Community 3 - "GoalType"
Cohesion: 0.06
Nodes (33): GoalSuggestion, GoalSuggestions, GoalType, backlogCleared, .description, gamesCompleted, hoursPlayed, .icon (+25 more)

### Community 4 - "TimerManager"
Cohesion: 0.09
Nodes (14): TimerManager, .activityState, .elapsedMinutes, .formattedTime, SavedSession, PlayTimerOverlay, .body, .overlayBackground (+6 more)

### Community 5 - "UsernameSetupView"
Cohesion: 0.06
Nodes (17): MainTabView, .body, SessionAccessoryModifier, FlowLayout, FlowResult, SearchEmptyStateView, .body, SearchResultRow (+9 more)

### Community 6 - "Backend"
Cohesion: 0.09
Nodes (11): Backend, Empty, ErrorAnswer, Field, Page, .token, BackendError, .errorDescription (+3 more)

### Community 7 - "ShelfPosterLayout"
Cohesion: 0.12
Nodes (10): ShelfPoster, .body, ShelfPosterLayout, Row, .games, ShelfPosterView, .body, .facts (+2 more)

### Community 8 - "ProfileView.swift"
Cohesion: 0.07
Nodes (33): .preview, GoalNotches, .body, ListDetailViewFromProfile, .gamesInList, ListPreviewCard, .body, MyListsSection (+25 more)

### Community 9 - "SpineFace"
Cohesion: 0.11
Nodes (16): SpineArt, .cost, .capHeight, .caseHeight, .spineCorner, .spineWidth, .body, PlatformBand (+8 more)

### Community 10 - "jobs"
Cohesion: 0.15
Nodes (13): name, runs-on, name, runs-on, jobs, archive, build-and-test, server (+5 more)

### Community 11 - "Game"
Cohesion: 0.13
Nodes (19): formatDuration(), Game, .artURL, .coverColor, .daysSinceStarted, .formattedPlayTime, .pegi, PlaySession (+11 more)

### Community 12 - ".body"
Cohesion: 0.11
Nodes (21): DetailSectionTitle, .body, GameJournalSection, .body, PlayDetailsSection, ReviewSection, .body, ScreenshotStrip (+13 more)

### Community 13 - "CodingKeys"
Cohesion: 0.12
Nodes (17): CodingKeys, completedAt, completion, coverURL, gameId, genres, isFavorite, isSpoiler (+9 more)

### Community 14 - ".body"
Cohesion: 0.16
Nodes (13): AdvancedFiltersSheet, .body, EmptyStateView, .emptyMessage, FilterButton, .body, FilterChip, .body (+5 more)

### Community 15 - "IGDBService"
Cohesion: 0.14
Nodes (8): IGDBService, Character, Game, .isConfigured, SearchResult, Cover, StickerArt, IGDBServiceTests

### Community 16 - "SocialService"
Cohesion: 0.10
Nodes (18): RemoteProfile, NewFollow, SocialService, .hasLegacyPrivateChoice, .isSharing, .myId, BlockedPlayersView, .body (+10 more)

### Community 17 - "DiaryView.swift"
Cohesion: 0.07
Nodes (32): AddPlaySessionView, .body, .canSave, .gameHeader, CalendarDayCell, .body, .dayNumber, CustomCalendarView (+24 more)

### Community 18 - "View"
Cohesion: 0.15
Nodes (19): ComparisonCard, ComparisonCover, ComparisonValueCell, .body, GameComparisonView, .body, .bothSelected, .comparisonDivider (+11 more)

### Community 19 - "OnboardingView"
Cohesion: 0.11
Nodes (24): BigButton, .body, CaseFan, .body, Hint, .body, OnboardingView, .choices (+16 more)

### Community 20 - "RemoteProfile"
Cohesion: 0.10
Nodes (25): AuthenticationServices, RemoteActivity, ActivityRow, .body, .hasReactionBar, .sentenceVerb, .verb, .who (+17 more)

### Community 21 - "SleeveBack"
Cohesion: 0.13
Nodes (17): BackFeature, CaseSleeve, .body, PlaySticker, .body, .shows, SleeveBack, .backdrop (+9 more)

### Community 22 - "GameList"
Cohesion: 0.14
Nodes (16): GameList, .color, AddGameToListView, .availableGames, .body, CreateListView, .body, .isEditing (+8 more)

### Community 23 - "ShelfViews.swift"
Cohesion: 0.10
Nodes (32): CaseCap, CaseCastShadow, .body, CaseContactShadow, .body, CaseFilm, .body, CaseInsert (+24 more)

### Community 24 - "BacklogPriority"
Cohesion: 0.07
Nodes (29): ProfileSection, .icon, .id, lists, stickers, .title, year, LocalizedLabel (+21 more)

### Community 25 - "env"
Cohesion: 0.07
Nodes (26): description, required, env, ARCHIVE_PATH, EXPORT_PATH, KEYCHAIN, KEYCHAIN_PASSWORD, PROJECT (+18 more)

### Community 26 - "PlaySessionLiveActivity.swift"
Cohesion: 0.11
Nodes (12): ActivityKit, AppIntents, PlaySessionAttributes, PlaySessionControl, TogglePlaySessionIntent, LockScreenView, .body, PauseButton (+4 more)

### Community 27 - "UserProfile"
Cohesion: 0.17
Nodes (10): UserProfile, .themeColor, EditProfileView, .body, .trimmedName, GameArtPicker, .body, PlatformChip (+2 more)

### Community 28 - "GameShareCard"
Cohesion: 0.25
Nodes (6): GameShareCard, .backgroundColor, .body, .textColor, ShareCardView, .body

### Community 29 - "Typography"
Cohesion: 0.17
Nodes (19): DS, Radius, Spacing, Typography, .body, .bodyLarge, .bodyMedium, .caption (+11 more)

### Community 30 - ".body"
Cohesion: 0.08
Nodes (27): AchievementToast, .body, ContentView, .body, Achievement, .progressPercentage, AchievementCard, .body (+19 more)

### Community 31 - "DemoShelf"
Cohesion: 0.24
Nodes (3): DemoFeedView, .body, DemoShelf

### Community 32 - "GamingPlatform"
Cohesion: 0.15
Nodes (13): GamingPlatform, .accentColor, .color, .description, .icon, .id, playstation, .setupInstructions (+5 more)

### Community 33 - "StickerMaker"
Cohesion: 0.19
Nodes (3): StickerMaker, Cutout, Print

### Community 34 - "CaseFront"
Cohesion: 0.12
Nodes (13): CaseFront, .insert, .panel, CaseOptics, CasePlastic, CaseSpec, PlatformBand.Kind, .isDVD (+5 more)

### Community 35 - "AccountService"
Cohesion: 0.21
Nodes (5): AccountService, AuthAnswer, Availability, .isSignedIn, MailStatus

### Community 36 - "CodingKeys"
Cohesion: 0.11
Nodes (19): CodingKeys, backgroundImage, backgroundImageAdditional, descriptionRaw, developers, esrbRating, genres, id (+11 more)

### Community 37 - "AuthView"
Cohesion: 0.06
Nodes (26): SecurityManager, AuthSecureField, .body, AuthTextField, .body, AuthView, AlertContent, .body (+18 more)

### Community 38 - "RAWGService"
Cohesion: 0.12
Nodes (8): IGDBCatalog, Shelf, newReleases, topRated, trending, upcoming, RAWGService, .hasValidAPIKey

### Community 39 - "Codable"
Cohesion: 0.30
Nodes (16): Combine, RAWGConfig, .apiKey, RAWGDeveloper, RAWGEsrbRating, RAWGGame, RAWGGameDetail, RAWGGameResponse (+8 more)

### Community 40 - "RemoteComment"
Cohesion: 0.14
Nodes (14): RemoteComment, .author, CodingKeys, activityId, createdAt, expand, id, text (+6 more)

### Community 41 - "Decodable"
Cohesion: 0.11
Nodes (15): Entry, Company, Cover, Named, Block, Follow, RecordId, ReportReason (+7 more)

### Community 42 - "Kind"
Cohesion: 0.25
Nodes (8): Kind, added, completed, platinum, played, rated, reviewed, .verb

### Community 44 - "CodingKeys"
Cohesion: 0.10
Nodes (20): CodingKeys, backgroundImage, description, descriptionRaw, developers, esrbRating, genres, id (+12 more)

### Community 45 - ".body"
Cohesion: 0.06
Nodes (22): APIKeyWarningView, .body, BacklogSuggestion, DiscoverView, .body, EndcapFeature, StoreShelf, .body (+14 more)

### Community 46 - "GameDetailView"
Cohesion: 0.22
Nodes (9): FaceOutCase, .body, .body, .shelf, .body, GameDetailView, .hasUnsavedChanges, .body (+1 more)

### Community 47 - "ModerationMenu"
Cohesion: 0.14
Nodes (13): ReportKind, activity, comment, player, BlockedPlayerNotice, .body, CommentRow, .body (+5 more)

### Community 48 - "ImportedGame"
Cohesion: 0.18
Nodes (12): AddAllImportedButton, .body, AllImportedGamesView, .body, .filteredGames, ConnectedAccountCard, .body, ImportedGameRow (+4 more)

### Community 50 - "StatisticsView.swift"
Cohesion: 0.11
Nodes (27): Charts, AdditionalStatsView, .body, .completionRate, ChartContainer, .body, .chartTitle, ChartTypeButton (+19 more)

### Community 51 - "YearlyGoalWidgetView"
Cohesion: 0.17
Nodes (12): BacklogPickWidget, .body, CurrentGameWidget, .body, GameboxdWidgets, .body, YearlyGoalWidget, .body (+4 more)

### Community 52 - "SharedDataProvider"
Cohesion: 0.23
Nodes (5): SharedDataProvider, Keys, Snapshot, WidgetGame, WidgetKit

### Community 53 - "EmptyState"
Cohesion: 0.16
Nodes (19): CoreText, EmptyState, .body, MetricCard, .body, PillSegmentedControl, .body, PrimaryButton (+11 more)

### Community 54 - "SwiftUI"
Cohesion: 0.17
Nodes (8): AboutView, .body, DataInfoRow, .body, SettingsRow, .body, SettingsView, .body

### Community 55 - "Plan"
Cohesion: 0.13
Nodes (6): SteamSessionSuggestion, SteamSync, SteamSyncRules, Plan, .body, SteamSyncTests

### Community 56 - "StudioBackdrop"
Cohesion: 0.25
Nodes (3): HapticManager, StudioBackdrop, .body

### Community 57 - "SteamService.swift"
Cohesion: 0.15
Nodes (16): SteamAchievementInfo, SteamConfig, .isConfigured, SteamGame, .coverURL, .headerURL, .lastPlayedDate, SteamOwnedGames (+8 more)

### Community 58 - "StickerView"
Cohesion: 0.15
Nodes (9): CopiedBadge, .body, copyPNG(), HoloSheen, LockedStickerSlot, .body, StickerView, .art (+1 more)

### Community 61 - "CaseSolid"
Cohesion: 0.20
Nodes (7): CaseMesh, ProfileStep, Stop, CaseSolid, .insertHeight, .panel, .spineRun

### Community 62 - "lib.js"
Cohesion: 0.17
Nodes (18): baseURL(), callbackURL(), checkProfileWords(), env(), igdb(), igdbToken(), isOffensive(), isOffensiveName() (+10 more)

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
Cohesion: 0.20
Nodes (7): BacklogPickEntry, BacklogPickProvider, CurrentGameEntry, CurrentGameProvider, YearlyGoalEntry, .progress, YearlyGoalProvider

### Community 68 - "LinkedAccount"
Cohesion: 0.18
Nodes (8): LinkedAccount, PlatformSyncResult, .isSuccess, .summary, LinkedAccountsView, .body, .connectedAccountsSection, .headerSection

### Community 69 - "PlayStationService.swift"
Cohesion: 0.16
Nodes (15): PlayStationConfig, .signInURL, TokenResponse, PSNGameListResponse, PSNGameTitle, PSNPlayedTitle, Concept, PSNPlayedTitlesResponse (+7 more)

### Community 70 - ".saveUserProfile"
Cohesion: 0.13
Nodes (5): .games, ShowcasePicker, .body, .candidates, .signedOut

### Community 71 - "CGFloat"
Cohesion: 0.07
Nodes (35): CaseHeader, .body, FrontPrint, PEGIBadge, .body, .color, PrintGrain, SpineFont (+27 more)

### Community 72 - "AboutSection"
Cohesion: 0.24
Nodes (8): AboutSection, .body, .dash, .developer, .release, ExpandableText, .body, .isTruncated

### Community 74 - "String"
Cohesion: 0.35
Nodes (5): SteamAchievement, SteamPlayerStats, SteamPlayerSummary, SteamRequest, SteamService

### Community 75 - "makeIsolatedStore"
Cohesion: 0.17
Nodes (4): ImportedGame, .completionPercentage, makeIsolatedStore(), PSNLibraryTests

### Community 76 - "MoodTag"
Cohesion: 0.15
Nodes (13): MoodTag, addictive, beautiful, challenging, .color, emotional, fun, .icon (+5 more)

### Community 77 - "String"
Cohesion: 0.18
Nodes (12): GamingHabitsView, .body, .favoritePlatform, .mostPlayedGenre, HabitCard, .body, PlatformChart, .body (+4 more)

### Community 78 - "OnlineBackup"
Cohesion: 0.19
Nodes (4): OnlineBackup, .isOn, Record, State

### Community 79 - "AchievementCategory"
Cohesion: 0.12
Nodes (14): AchievementCategory, collection, dedication, exploration, .icon, social, time, AchievementDefinition (+6 more)

### Community 81 - "GameDetailHeader"
Cohesion: 0.12
Nodes (13): .body, AddToListSheet, .body, GameDetailHeader, .ratingLabel, .subtitle, ShotIndex, PlatformPicker (+5 more)

### Community 82 - "AccountError"
Cohesion: 0.22
Nodes (8): AccountError, confirmEmail, .errorDescription, invalidUsername, message, noMailServer, notConfigured, usernameTaken

### Community 83 - "LegalPage"
Cohesion: 0.27
Nodes (9): LegalPage, .id, privacy, Section, .sections, terms, .title, LegalView (+1 more)

### Community 84 - "ShelfTip"
Cohesion: 0.16
Nodes (9): EnvironmentValues, ShelfTip, .image, .message, .title, SpinCaseTip, .image, .message (+1 more)

### Community 85 - "LinkPlatformSheet"
Cohesion: 0.27
Nodes (3): LinkPlatformSheet, .body, .playStationSignIn

### Community 87 - ".stickers"
Cohesion: 0.30
Nodes (6): .body, albumEntries(), StickerAlbumSection, .body, StickerAlbumView, .body

### Community 89 - ".saveGameLists"
Cohesion: 0.09
Nodes (3): completion, .body, .body

### Community 90 - "CodingKeys"
Cohesion: 0.14
Nodes (14): CodingKeys, comments, createdAt, expand, gameCoverURL, gameTitle, id, kind (+6 more)

### Community 91 - "GameDifficulty"
Cohesion: 0.17
Nodes (8): GameDifficulty, custom, easy, hard, normal, veryHard, AppLocaleTests, .isFrench

### Community 93 - "LibraryView"
Cohesion: 0.19
Nodes (10): GameListRow, .body, LibraryView, .activeFiltersCount, .availableGenres, .availablePlatforms, .availableYears, .filteredGames (+2 more)

### Community 94 - "Kind"
Cohesion: 0.20
Nodes (10): Kind, mac, mobile, pc, ps4, ps5, switch1, switch2 (+2 more)

### Community 95 - "String"
Cohesion: 0.14
Nodes (4): PlayStationService, PSNLibrary, PSNUserProfileResponse, Avatar

### Community 97 - "NotificationsSettingsView"
Cohesion: 0.33
Nodes (4): NotificationsSettingsView, .body, .notificationStatusColor, .notificationStatusText

### Community 98 - "StarRow"
Cohesion: 0.16
Nodes (9): StarRating, .body, .shown, .step, StarRow, .body, Stars, .body (+1 more)

### Community 99 - "CurrentGameWidgetView"
Cohesion: 0.33
Nodes (4): CurrentGameWidgetView, .body, .emptyView, formatPlayTime()

### Community 100 - "BacklogPriority"
Cohesion: 0.20
Nodes (10): BacklogPriority, .color, high, .icon, .label, low, medium, .sortOrder (+2 more)

### Community 101 - "GameStatus"
Cohesion: 0.22
Nodes (9): GameStatus, .color, completed, .icon, none, platinum, playing, shelved (+1 more)

### Community 102 - "GameboxdApp"
Cohesion: 0.11
Nodes (3): GameboxdApp, .body, NotificationDelegate

### Community 105 - "RemoteLibraryGame"
Cohesion: 0.24
Nodes (4): RemoteLibraryGame, .asGame, .gameStatus, .id

### Community 106 - "BackendConfig"
Cohesion: 0.40
Nodes (3): BackendConfig, .isConfigured, .url

### Community 107 - "CodingKeys"
Cohesion: 0.25
Nodes (8): CodingKeys, avatarURL, bio, displayName, id, isPublic, steamId, username

### Community 108 - "ci.yml"
Cohesion: 0.20
Nodes (9): concurrency, cancel-in-progress, group, name, on, pull_request, push, branches (+1 more)

### Community 109 - "CodingKey"
Cohesion: 0.29
Nodes (7): Author, CodingKeys, displayName, username, Expand, CodingKeys, user

### Community 111 - "iCloudSyncView"
Cohesion: 0.19
Nodes (9): iCloudSyncView, .body, SyncStatus, .color, error, .icon, idle, success (+1 more)

### Community 112 - ".publish"
Cohesion: 0.19
Nodes (3): NewActivity, Reactions, ReactionsTests

### Community 114 - "TiltMotion"
Cohesion: 0.28
Nodes (5): CoreMotion, TiltMotion, .body, .body, Observation

### Community 115 - "CodingKeys"
Cohesion: 0.50
Nodes (4): CodingKeys, accountId, earnedTrophies, trophyLevel

### Community 118 - "SteamAchievementsSection"
Cohesion: 0.28
Nodes (3): SteamAchievementsSection, .body, SteamSuggestionsBanner

### Community 120 - "BacklogPickWidgetView"
Cohesion: 0.67
Nodes (3): BacklogPickWidgetView, .body, .emptyView

### Community 121 - "steps"
Cohesion: 0.39
Nodes (9): steps, steps, steps, if, name, run, uses, working-directory (+1 more)

### Community 122 - "Foundation"
Cohesion: 0.14
Nodes (5): CryptoKit, Foundation, AppInfo, .version, Locale

### Community 125 - "PlayStationServiceError"
Cohesion: 0.22
Nodes (9): PlayStationServiceError, decodingError, .errorDescription, invalidNPSSO, networkError, notSignedIn, rateLimited, signInFailed (+1 more)

### Community 127 - ".swiftlint.yml"
Cohesion: 0.40
Nodes (4): disabled_rules, excluded, included, opt_in_rules

### Community 130 - "SteamServiceError"
Cohesion: 0.22
Nodes (9): SteamServiceError, decodingError, .errorDescription, invalidSteamId, networkError, noGamesFound, notConfigured, profilePrivate (+1 more)

### Community 132 - "smoke-test.sh script"
Cohesion: 0.61
Nodes (7): call(), check(), counts(), length(), post(), smoke-test.sh script, signup()

### Community 134 - "GameCard"
Cohesion: 0.33
Nodes (5): CompactGameCard, .body, GameCard, .body, .body

### Community 139 - "SortOption"
Cohesion: 0.29
Nodes (7): SortOption, playtime, priority, rating, recent, title, year

### Community 141 - "5_reactions.js"
Cohesion: 0.38
Nodes (3): didNotBlockMe(), notBlocked(), visible()

### Community 143 - "Barcode"
Cohesion: 0.67
Nodes (3): Barcode, .body, .smallPrint

### Community 144 - "PlankTop"
Cohesion: 0.40
Nodes (4): PlankTop, .body, ShelfPlank, .body

### Community 145 - "ViewStyle"
Cohesion: 0.33
Nodes (6): ViewStyle, grid, .icon, .label, list, shelf

### Community 148 - "AvatarKind"
Cohesion: 0.50
Nodes (4): AvatarKind, emoji, game, photo

### Community 150 - "with"
Cohesion: 0.50
Nodes (4): with, name, path, retention-days

## Knowledge Gaps
- **491 isolated node(s):** `.version`, `terms`, `privacy`, `.id`, `.title` (+486 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 834 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **35 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `GameStore` connect `GameStore` to `GoalType`, `ProfileView.swift`, `Game`, `.body`, `DiaryView.swift`, `GameList`, `UserProfile`, `.body`, `GamingPlatform`, `.body`, `GameDetailView`, `ImportedGame`, `FileStore`, `StatisticsView.swift`, `SharedDataProvider`, `Plan`, `GameStoreTests`, `Sticker`, `LinkedAccount`, `.saveUserProfile`, `SwiftUI`, `makeIsolatedStore`, `OnlineBackup`, `AchievementCategory`, `LinkPlatformSheet`, `DiscoverCache`, `.stickers`, `FileStoreTests`, `.saveGameLists`, `LibraryView`, `GameboxdApp`, `iCloudSyncView`, `LibrarySync`, `Foundation`, `.refreshPlayStationGames`, `CustomTagsView`, `ExportData`?**
  _High betweenness centrality (0.159) - this node is a cross-community bridge._
- **Are the 38 inferred relationships involving `GameStore` (e.g. with `.body` and `.recentlyUnlocked`) actually correct?**
  _`GameStore` has 38 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.version`, `terms`, `privacy` to the rest of the system?**
  _491 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `CachedAsyncImage` be split into smaller, more focused modules?**
  _Cohesion score 0.0650103519668737 - nodes in this community are weakly interconnected._
- **Why does `UUID` connect `Game` to `GameStore`, `Backend`, `SocialService`, `RemoteProfile`, `GameList`, `UserProfile`, `AccountService`, `RemoteComment`, `Decodable`, `ModerationMenu`, `FileStore`, `Plan`, `Sticker`, `LinkedAccount`, `makeIsolatedStore`, `OnlineBackup`, `AchievementCategory`, `StickerService`, `.saveGameLists`, `LibrarySyncTests`, `PSNTokenStore`, `RemoteLibraryGame`, `LibrarySync`?**
  _High betweenness centrality (0.081) - this node is a cross-community bridge._
- **Are the 46 inferred relationships involving `Game` (e.g. with `.earned()` and `.push()`) actually correct?**
  _`Game` has 46 INFERRED edges - model-reasoned connections that need verification._
- **Should `.makeCase` be split into smaller, more focused modules?**
  _Cohesion score 0.14285714285714285 - nodes in this community are weakly interconnected._