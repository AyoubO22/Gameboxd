# Graph Report - Gameboxd  (2026-12-24)

## Corpus Check
- 111 files · ~97,753 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 21 file(s) not represented in the graph (top: .ttf 5, .plist 3, (none) 2)

## Summary
- 2473 nodes · 5734 edges · 139 communities (109 shown, 30 thin omitted)
- Extraction: 89% EXTRACTED · 11% INFERRED · 0% AMBIGUOUS · INFERRED: 613 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `3f2bace0`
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
- SteamService.swift
- ProfileView.swift
- ShelfViews.swift
- steps
- Game
- .body
- RemoteLibraryGame
- StatisticsView.swift
- IGDBService
- SocialService
- DiaryView.swift
- View
- OnboardingView
- SocialView
- SleeveBack
- GameList
- PlatformBand.Kind
- CGFloat
- env
- PlaySessionLiveActivity.swift
- UserProfile
- Typography
- EmptyState
- .saveUserProfile
- GameboxdApp
- GamingPlatform
- StickerMaker
- Codable
- AccountService
- .body
- AuthView
- ImportedGame
- RAWGService
- .saveGames
- Decodable
- RemoteActivity
- .earned
- CodingKeys
- LinkedAccountsView
- SpineFont
- CaseIterable
- Foundation
- FileStore
- CodingKeys
- Section
- .body
- String
- SwiftUI
- SteamSessionSuggestion
- GameDetailView
- GameboxdWidget.swift
- StickerView
- CodingKeys
- AddPlaySessionView
- LibraryView
- lib.js
- Sticker
- ComparisonSubRatingRow
- RecommendationGameCard
- Context
- Gameboxd
- Achievement
- String
- PlatformBand
- AchievementsView
- PlayStationService.swift
- ZoomableImage
- GameDetailHeader
- makeIsolatedStore
- MoodTag
- PlayStationService
- PSNTokenStore
- SecurityManager
- StickerService
- AchievementsView.swift
- GameStoreTests
- .distinct
- SharedDataProvider
- Plan
- .stickers
- FileStoreTests
- .body
- CodingKeys
- ShelfTip
- BacklogPickWidget
- StudioMark
- Kind
- SteamAchievementsSection
- SyncStatus
- NotificationsSettingsView
- GameShareCard
- XCTestCase
- PressableCardStyle
- GameStatus
- PSNGameTitle
- PlayStationServiceError
- SteamServiceError
- AchievementCategory
- AccountError
- CodingKeys
- TogglePlaySessionIntent
- NoRedirects
- CustomTagsView
- iCloudSyncView
- .body
- ShareSheet
- GameCard
- String
- Gameboxd
- CodingKey
- GameDifficulty
- Barcode
- PlankTop
- ViewStyle
- ChartType
- ShareCardStyle
- .init
- .swiftlint.yml
- AvatarKind
- CodingKeys
- .score
- HapticManager
- BacklogPickWidgetView
- PlayStationConfig
- CLAUDE.md
- start.sh

## God Nodes (most connected - your core abstractions)
1. `GameStore` - 199 edges
2. `Game` - 63 edges
3. `GameStatus` - 40 edges
4. `CachedAsyncImage` - 39 edges
5. `PlaySession` - 35 edges
6. `PlatformBand` - 35 edges
7. `ImportedGame` - 33 edges
8. `GameList` - 30 edges
9. `RemoteLibraryGame` - 29 edges
10. `ImageCache` - 29 edges

## Surprising Connections (you probably didn't know these)
- `Under the hood` --references--> `FileStore`  [INFERRED]
  README.md → Gameboxd/Services/FileStore.swift
- `Under the hood` --references--> `SecurityManager`  [INFERRED]
  README.md → Gameboxd/Services/SecurityManager.swift
- `makeIsolatedStore()` --calls--> `FileStore`  [INFERRED]
  GameboxdTests/GameStoreTests.swift → Gameboxd/Services/FileStore.swift
- `.body` --calls--> `TogglePlaySessionIntent`  [INFERRED]
  GameboxdWidget/PlaySessionLiveActivity.swift → Gameboxd/Services/PlaySessionActivity.swift
- `.filteredAchievements` --references--> `Achievement`  [INFERRED]
  Gameboxd/Views/Screen/AchievementsView.swift → Gameboxd/Models/Achievement.swift

## Import Cycles
- None detected.

## Communities (139 total, 30 thin omitted)

### Community 0 - "CachedAsyncImage"
Cohesion: 0.06
Nodes (20): CoreImage, CoreImage.CIFilterBuiltins, CryptoKit, CachedAsyncImage, .body, ImageCache, UIColor, Color (+12 more)

### Community 1 - ".makeCase"
Cohesion: 0.05
Nodes (24): CoreMotion, TiltMotion, CaseMesh, ProfileStep, Stop, CaseSolid, .insertHeight, .panel (+16 more)

### Community 2 - "GameStore"
Cohesion: 0.06
Nodes (19): .lockedAchievements, .unlockedAchievements, DiscoverCache, GameStore, .achievementAlerts, StorageKeys, .averageRating, .backlog (+11 more)

### Community 3 - "GoalType"
Cohesion: 0.06
Nodes (33): GoalSuggestion, GoalSuggestions, GoalType, backlogCleared, .description, gamesCompleted, hoursPlayed, .icon (+25 more)

### Community 4 - "TimerManager"
Cohesion: 0.09
Nodes (14): TimerManager, .activityState, .elapsedMinutes, .formattedTime, SavedSession, PlayTimerOverlay, .body, .overlayBackground (+6 more)

### Community 5 - "UsernameSetupView"
Cohesion: 0.06
Nodes (18): DiaryView, MainTabView, .body, SessionAccessoryModifier, FlowLayout, FlowResult, SearchEmptyStateView, .body (+10 more)

### Community 6 - "Backend"
Cohesion: 0.08
Nodes (13): Backend, ErrorAnswer, Field, Page, .token, BackendConfig, .isConfigured, .url (+5 more)

### Community 7 - "SteamService.swift"
Cohesion: 0.13
Nodes (21): SteamAchievement, SteamAchievementInfo, SteamConfig, .isConfigured, SteamGame, .coverURL, .headerURL, .lastPlayedDate (+13 more)

### Community 8 - "ProfileView.swift"
Cohesion: 0.08
Nodes (30): GoalNotches, .body, ListPreviewCard, .body, MyListsSection, .body, ProfileAvatar, .body (+22 more)

### Community 9 - "ShelfViews.swift"
Cohesion: 0.12
Nodes (23): BlankFront, CaseCap, CaseCastShadow, .body, CaseContactShadow, .body, FilmReflection, .body (+15 more)

### Community 10 - "steps"
Cohesion: 0.07
Nodes (35): name, runs-on, steps, concurrency, cancel-in-progress, group, jobs, build-and-test (+27 more)

### Community 11 - "Game"
Cohesion: 0.13
Nodes (18): formatDuration(), Game, .artURL, .coverColor, .daysSinceStarted, .formattedPlayTime, .pegi, PlaySession (+10 more)

### Community 12 - ".body"
Cohesion: 0.11
Nodes (24): AboutSection, .body, .dash, .developer, .release, DetailSectionTitle, .body, GameJournalSection (+16 more)

### Community 13 - "RemoteLibraryGame"
Cohesion: 0.10
Nodes (7): LibrarySync, LibraryChange, RemoteLibraryGame, .asGame, .gameStatus, .id, LibrarySyncTests

### Community 14 - "StatisticsView.swift"
Cohesion: 0.10
Nodes (27): Charts, AdditionalStatsView, .completionRate, ChartContainer, .body, .chartTitle, ChartTypeButton, .body (+19 more)

### Community 15 - "IGDBService"
Cohesion: 0.14
Nodes (8): IGDBService, Character, Game, .isConfigured, SearchResult, Cover, StickerArt, IGDBServiceTests

### Community 16 - "SocialService"
Cohesion: 0.11
Nodes (10): NewFollow, SocialService, .hasLegacyPrivateChoice, .isSharing, .myId, .body, .body, .body (+2 more)

### Community 17 - "DiaryView.swift"
Cohesion: 0.09
Nodes (23): CalendarDayCell, .body, .dayNumber, CustomCalendarView, .body, .daysInMonth, .monthTitle, DiaryCalendarView (+15 more)

### Community 18 - "View"
Cohesion: 0.17
Nodes (17): ComparisonCard, ComparisonCover, ComparisonValueCell, .body, GameComparisonView, .body, .bothSelected, .comparisonDivider (+9 more)

### Community 19 - "OnboardingView"
Cohesion: 0.11
Nodes (24): BigButton, .body, CaseFan, .body, Hint, .body, OnboardingView, .choices (+16 more)

### Community 20 - "SocialView"
Cohesion: 0.10
Nodes (24): AuthenticationServices, ActivityRow, .body, .sentenceVerb, .verb, .who, FollowButton, NowPlayingStrip (+16 more)

### Community 21 - "SleeveBack"
Cohesion: 0.13
Nodes (18): BackFeature, CaseSleeve, .body, PlaySticker, .body, .shows, SleeveBack, .backdrop (+10 more)

### Community 22 - "GameList"
Cohesion: 0.13
Nodes (18): GameList, .color, AddGameToListView, .availableGames, .body, CreateListView, .body, .isEditing (+10 more)

### Community 23 - "PlatformBand.Kind"
Cohesion: 0.10
Nodes (18): CaseFront, .insert, .panel, CaseOptics, CasePlastic, CaseSpec, PlatformBand.Kind, .isDVD (+10 more)

### Community 24 - "CGFloat"
Cohesion: 0.14
Nodes (16): CaseHeader, .body, PEGIBadge, .body, .color, PrintGrain, SpineHeader, .body (+8 more)

### Community 25 - "env"
Cohesion: 0.07
Nodes (26): description, required, env, ARCHIVE_PATH, EXPORT_PATH, KEYCHAIN, KEYCHAIN_PASSWORD, PROJECT (+18 more)

### Community 26 - "PlaySessionLiveActivity.swift"
Cohesion: 0.10
Nodes (13): ActivityKit, AppIntents, PlaySessionAttributes, ContentState, .isPaused, LockScreenView, .body, PauseButton (+5 more)

### Community 27 - "UserProfile"
Cohesion: 0.12
Nodes (12): UserProfile, .themeColor, ExportData, EditProfileView, .body, .preview, .trimmedName, GameArtPicker (+4 more)

### Community 28 - "Typography"
Cohesion: 0.16
Nodes (20): DS, Radius, Spacing, Typography, .body, .bodyLarge, .bodyMedium, .caption (+12 more)

### Community 29 - "EmptyState"
Cohesion: 0.14
Nodes (20): CoreText, EmptyState, .body, Font.TextStyle, .uiKit, MetricCard, .body, PillSegmentedControl (+12 more)

### Community 30 - ".saveUserProfile"
Cohesion: 0.11
Nodes (6): .games, .body, .body, ShowcasePicker, .body, .candidates

### Community 31 - "GameboxdApp"
Cohesion: 0.09
Nodes (4): GameboxdApp, .body, NotificationDelegate, DemoShelf

### Community 32 - "GamingPlatform"
Cohesion: 0.13
Nodes (17): GamingPlatform, .accentColor, .color, .description, .icon, .id, playstation, .setupInstructions (+9 more)

### Community 33 - "StickerMaker"
Cohesion: 0.19
Nodes (3): StickerMaker, Cutout, Print

### Community 34 - "Codable"
Cohesion: 0.28
Nodes (16): Combine, RAWGConfig, .apiKey, RAWGDeveloper, RAWGEsrbRating, RAWGGame, RAWGGameDetail, RAWGGameResponse (+8 more)

### Community 35 - "AccountService"
Cohesion: 0.22
Nodes (6): AccountService, AuthAnswer, Availability, .isSignedIn, MailStatus, RemoteProfile

### Community 36 - ".body"
Cohesion: 0.15
Nodes (15): AdvancedFiltersSheet, .body, EmptyStateView, .emptyMessage, FilterButton, .body, FilterChip, .body (+7 more)

### Community 37 - "AuthView"
Cohesion: 0.13
Nodes (15): AuthSecureField, .body, AuthTextField, .body, AuthView, AlertContent, .body, .normalizedUsername (+7 more)

### Community 38 - "ImportedGame"
Cohesion: 0.16
Nodes (13): ImportedGame, .completionPercentage, AddAllImportedButton, .body, AllImportedGamesView, .body, .filteredGames, ConnectedAccountCard (+5 more)

### Community 41 - "Decodable"
Cohesion: 0.17
Nodes (11): Empty, IGDBCatalog, Entry, Company, Cover, Named, Shelf, newReleases (+3 more)

### Community 42 - "RemoteActivity"
Cohesion: 0.13
Nodes (14): Follow, NewActivity, RemoteActivity, Author, Expand, Kind, added, completed (+6 more)

### Community 44 - "CodingKeys"
Cohesion: 0.10
Nodes (20): CodingKeys, backgroundImage, description, descriptionRaw, developers, esrbRating, genres, id (+12 more)

### Community 45 - "LinkedAccountsView"
Cohesion: 0.14
Nodes (7): LinkedAccountsView, .body, .connectedAccountsSection, .headerSection, LinkPlatformSheet, .body, .playStationSignIn

### Community 46 - "SpineFont"
Cohesion: 0.17
Nodes (12): SpineFont, bigShoulders, compressed, futura, helvetica, Lines, nintendo, .tracking (+4 more)

### Community 47 - "CaseIterable"
Cohesion: 0.11
Nodes (18): BacklogPriority, .color, high, .icon, low, medium, .sortOrder, urgent (+10 more)

### Community 48 - "Foundation"
Cohesion: 0.15
Nodes (8): Foundation, RemoteImage, PlayerLibrarySection, .body, RemoteCover, .body, RemoteGameSheet, .body

### Community 49 - "FileStore"
Cohesion: 0.19
Nodes (3): FileStore, .hasData, .signedOut

### Community 50 - "CodingKeys"
Cohesion: 0.11
Nodes (19): CodingKeys, backgroundImage, backgroundImageAdditional, descriptionRaw, developers, esrbRating, genres, id (+11 more)

### Community 51 - "Section"
Cohesion: 0.18
Nodes (11): GameSpine, ShelfLabel, .body, ShelfLibrary, .body, Section, .sections, ShelfLight (+3 more)

### Community 52 - ".body"
Cohesion: 0.19
Nodes (9): APIKeyWarningView, .body, BacklogSuggestion, .body, DiscoverView, .body, EndcapFeature, StoreShelf (+1 more)

### Community 53 - "String"
Cohesion: 0.13
Nodes (16): .body, GamingHabitsView, .body, .favoritePlatform, .mostPlayedGenre, HabitCard, .body, PlatformChart (+8 more)

### Community 54 - "SwiftUI"
Cohesion: 0.18
Nodes (4): EnvironmentValues, SwiftUI, TipKit, UserNotifications

### Community 55 - "SteamSessionSuggestion"
Cohesion: 0.20
Nodes (4): SteamSessionSuggestion, SteamSync, SteamSyncRules, .body

### Community 56 - "GameDetailView"
Cohesion: 0.20
Nodes (8): FaceOutCase, .body, .body, .body, GameDetailView, .hasUnsavedChanges, .body, .body

### Community 57 - "GameboxdWidget.swift"
Cohesion: 0.17
Nodes (11): BacklogPickEntry, CurrentGameEntry, CurrentGameWidgetView, .body, .emptyView, formatPlayTime(), YearlyGoalEntry, .progress (+3 more)

### Community 58 - "StickerView"
Cohesion: 0.14
Nodes (10): CopiedBadge, .body, copyPNG(), HoloSheen, LockedStickerSlot, .body, StickerView, .art (+2 more)

### Community 59 - "CodingKeys"
Cohesion: 0.12
Nodes (17): CodingKeys, completedAt, completion, coverURL, gameId, genres, isFavorite, isSpoiler (+9 more)

### Community 60 - "AddPlaySessionView"
Cohesion: 0.15
Nodes (9): StarRating, .body, AddPlaySessionView, .body, .canSave, .gameHeader, GamePickerView, .body (+1 more)

### Community 61 - "LibraryView"
Cohesion: 0.13
Nodes (15): LibraryView, .activeFiltersCount, .availableGenres, .availablePlatforms, .availableYears, .filteredGames, .gameCountLabel, .shelfGames (+7 more)

### Community 62 - "lib.js"
Cohesion: 0.23
Nodes (13): baseURL(), callbackURL(), env(), igdb(), igdbToken(), LIBRARY_FIELDS, makeState(), query() (+5 more)

### Community 63 - "Sticker"
Cohesion: 0.13
Nodes (12): Sticker, .hasArt, .isHolo, .isOutOfArt, Reason, completed, .isPlaytime, .label (+4 more)

### Community 64 - "ComparisonSubRatingRow"
Cohesion: 0.15
Nodes (13): ComparisonSubRatingRow, .body, .leftIsWinner, .rightIsWinner, PickerSide, .id, left, right (+5 more)

### Community 65 - "RecommendationGameCard"
Cohesion: 0.21
Nodes (10): LoadingRecommendationsView, .body, RecommendationGameCard, .body, .isInLibrary, RecommendationSection, RecommendationSectionView, .body (+2 more)

### Community 66 - "Context"
Cohesion: 0.25
Nodes (3): BacklogPickProvider, CurrentGameProvider, YearlyGoalProvider

### Community 68 - "Achievement"
Cohesion: 0.22
Nodes (7): Achievement, .progressPercentage, AchievementDefinition, AchievementDefinitions, CustomTag, .color, GameNotification

### Community 69 - "String"
Cohesion: 0.20
Nodes (3): PSNLibrary, PSNUserProfileResponse, Avatar

### Community 70 - "PlatformBand"
Cohesion: 0.18
Nodes (8): .capHeight, .caseHeight, .spineCorner, .spineWidth, FrontPrint, .body, PlatformBand, .body

### Community 71 - "AchievementsView"
Cohesion: 0.14
Nodes (10): AchievementProgressHeader, .body, .progress, AchievementsView, .body, .filteredAchievements, .recentlyUnlocked, .unlockedCount (+2 more)

### Community 72 - "PlayStationService.swift"
Cohesion: 0.25
Nodes (9): PSNPlayedTitle, Concept, PSNPlayedTitlesResponse, PSNTrophyCounts, .total, PSNTrophyListResponse, Trophy, PSNTrophySummaryResponse (+1 more)

### Community 73 - "ZoomableImage"
Cohesion: 0.21
Nodes (7): ExpandableText, .body, .isTruncated, ScreenshotViewer, .body, ZoomableImage, .body

### Community 74 - "GameDetailHeader"
Cohesion: 0.18
Nodes (9): AddToListSheet, GameDetailHeader, .subtitle, ShotIndex, PlatformPicker, .band, .choices, SubRatingRow (+1 more)

### Community 76 - "MoodTag"
Cohesion: 0.15
Nodes (13): MoodTag, addictive, beautiful, challenging, .color, emotional, fun, .icon (+5 more)

### Community 77 - "PlayStationService"
Cohesion: 0.26
Nodes (3): PlayStationService, TokenResponse, PSNProfileResponse

### Community 79 - "SecurityManager"
Cohesion: 0.21
Nodes (4): SecurityManager, .isFormValid, SecurityManagerTests, Under the hood

### Community 82 - "AchievementsView.swift"
Cohesion: 0.24
Nodes (11): AchievementCard, .body, .color, achievementColor(), AchievementDetailSheet, .body, .color, RecentAchievementBadge (+3 more)

### Community 85 - "SharedDataProvider"
Cohesion: 0.29
Nodes (4): SharedDataProvider, Keys, Snapshot, WidgetGame

### Community 87 - ".stickers"
Cohesion: 0.30
Nodes (6): .body, albumEntries(), StickerAlbumSection, .body, StickerAlbumView, .body

### Community 89 - ".body"
Cohesion: 0.25
Nodes (4): AchievementToast, .body, ContentView, .body

### Community 90 - "CodingKeys"
Cohesion: 0.18
Nodes (11): CodingKeys, createdAt, expand, gameCoverURL, gameTitle, id, kind, minutes (+3 more)

### Community 91 - "ShelfTip"
Cohesion: 0.22
Nodes (8): ShelfTip, .image, .message, .title, SpinCaseTip, .image, .message, .title

### Community 92 - "BacklogPickWidget"
Cohesion: 0.27
Nodes (8): BacklogPickWidget, .body, CurrentGameWidget, .body, GameboxdWidgets, .body, YearlyGoalWidget, .body

### Community 93 - "StudioMark"
Cohesion: 0.22
Nodes (8): StudioMark, .body, .nintendo, Style, name, nintendo, playstationStudios, xboxGameStudios

### Community 94 - "Kind"
Cohesion: 0.20
Nodes (10): Kind, mac, mobile, pc, ps4, ps5, switch1, switch2 (+2 more)

### Community 95 - "SteamAchievementsSection"
Cohesion: 0.24
Nodes (4): SteamAchievementsSection, .body, SteamSuggestionsBanner, .body

### Community 96 - "SyncStatus"
Cohesion: 0.20
Nodes (9): SyncStatus, .color, error, .icon, idle, success, syncing, SettingsRow (+1 more)

### Community 97 - "NotificationsSettingsView"
Cohesion: 0.33
Nodes (4): NotificationsSettingsView, .body, .notificationStatusColor, .notificationStatusText

### Community 98 - "GameShareCard"
Cohesion: 0.27
Nodes (5): GameShareCard, .backgroundColor, .body, .textColor, ShareCardView

### Community 101 - "GameStatus"
Cohesion: 0.22
Nodes (9): GameStatus, .color, completed, .icon, none, platinum, playing, shelved (+1 more)

### Community 103 - "PlayStationServiceError"
Cohesion: 0.22
Nodes (9): PlayStationServiceError, decodingError, .errorDescription, invalidNPSSO, networkError, notSignedIn, rateLimited, signInFailed (+1 more)

### Community 104 - "SteamServiceError"
Cohesion: 0.22
Nodes (9): SteamServiceError, decodingError, .errorDescription, invalidSteamId, networkError, noGamesFound, notConfigured, profilePrivate (+1 more)

### Community 105 - "AchievementCategory"
Cohesion: 0.25
Nodes (8): AchievementCategory, collection, completion, dedication, exploration, .icon, social, time

### Community 106 - "AccountError"
Cohesion: 0.25
Nodes (8): AccountError, confirmEmail, .errorDescription, invalidUsername, message, noMailServer, notConfigured, usernameTaken

### Community 107 - "CodingKeys"
Cohesion: 0.25
Nodes (8): CodingKeys, avatarURL, bio, displayName, id, isPublic, steamId, username

### Community 108 - "TogglePlaySessionIntent"
Cohesion: 0.25
Nodes (3): PlaySessionControl, TogglePlaySessionIntent, .body

### Community 112 - ".body"
Cohesion: 0.32
Nodes (4): AboutView, .body, SettingsView, .body

### Community 114 - "GameCard"
Cohesion: 0.33
Nodes (5): CompactGameCard, .body, GameCard, .body, .body

### Community 115 - "String"
Cohesion: 0.38
Nodes (4): AppIconPickerView, .body, DataInfoRow, .body

### Community 116 - "Gameboxd"
Cohesion: 0.29
Nodes (6): Credits, Gameboxd, Getting started, Project status, Project structure, What it does

### Community 117 - "CodingKey"
Cohesion: 0.33
Nodes (5): CodingKeys, displayName, username, CodingKeys, user

### Community 118 - "GameDifficulty"
Cohesion: 0.33
Nodes (6): GameDifficulty, custom, easy, hard, normal, veryHard

### Community 120 - "Barcode"
Cohesion: 0.67
Nodes (3): Barcode, .body, .smallPrint

### Community 121 - "PlankTop"
Cohesion: 0.40
Nodes (4): PlankTop, .body, ShelfPlank, .body

### Community 122 - "ViewStyle"
Cohesion: 0.33
Nodes (6): ViewStyle, grid, .icon, .label, list, shelf

### Community 123 - "ChartType"
Cohesion: 0.33
Nodes (6): ChartType, byGenre, byPlatform, byRating, byStatus, gamesPerMonth

### Community 125 - "ShareCardStyle"
Cohesion: 0.40
Nodes (5): ShareCardStyle, dark, gradient, light, minimal

### Community 127 - ".swiftlint.yml"
Cohesion: 0.40
Nodes (4): disabled_rules, excluded, included, opt_in_rules

### Community 128 - "AvatarKind"
Cohesion: 0.50
Nodes (4): AvatarKind, emoji, game, photo

### Community 129 - "CodingKeys"
Cohesion: 0.50
Nodes (4): CodingKeys, accountId, earnedTrophies, trophyLevel

### Community 132 - "BacklogPickWidgetView"
Cohesion: 0.67
Nodes (3): BacklogPickWidgetView, .body, .emptyView

## Knowledge Gaps
- **461 isolated node(s):** `.body`, `.progressPercentage`, `collection`, `completion`, `time` (+456 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 753 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **30 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `GameStore` connect `GameStore` to `GoalType`, `ProfileView.swift`, `Game`, `RemoteLibraryGame`, `StatisticsView.swift`, `DiaryView.swift`, `GameList`, `UserProfile`, `.saveUserProfile`, `GameboxdApp`, `GamingPlatform`, `.body`, `ImportedGame`, `.saveGames`, `LinkedAccountsView`, `FileStore`, `.body`, `SwiftUI`, `SteamSessionSuggestion`, `GameDetailView`, `AddPlaySessionView`, `LibraryView`, `Sticker`, `RecommendationGameCard`, `Achievement`, `AchievementsView`, `makeIsolatedStore`, `.load`, `GameStoreTests`, `SharedDataProvider`, `.stickers`, `FileStoreTests`, `.body`, `CustomTagsView`, `iCloudSyncView`, `.refreshPlayStationGames`?**
  _High betweenness centrality (0.194) - this node is a cross-community bridge._
- **Are the 39 inferred relationships involving `GameStore` (e.g. with `.body` and `.recentlyUnlocked`) actually correct?**
  _`GameStore` has 39 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.body`, `.progressPercentage`, `collection` to the rest of the system?**
  _461 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `CachedAsyncImage` be split into smaller, more focused modules?**
  _Cohesion score 0.0639269406392694 - nodes in this community are weakly interconnected._
- **Why does `SwiftUI` connect `SwiftUI` to `CachedAsyncImage`, `.makeCase`, `GoalType`, `TimerManager`, `UsernameSetupView`, `ProfileView.swift`, `ShelfViews.swift`, `Game`, `.body`, `RemoteLibraryGame`, `StatisticsView.swift`, `DiaryView.swift`, `View`, `OnboardingView`, `SocialView`, `SleeveBack`, `GameList`, `PlatformBand.Kind`, `CGFloat`, `PlaySessionLiveActivity.swift`, `UserProfile`, `EmptyState`, `GameboxdApp`, `GamingPlatform`, `Codable`, `.body`, `AuthView`, `ImportedGame`, `.body`, `GameboxdWidget.swift`, `StickerView`, `AddPlaySessionView`, `RecommendationGameCard`, `Achievement`, `GameDetailHeader`, `AchievementsView.swift`, `.stickers`, `.body`, `SteamAchievementsSection`, `GameShareCard`, `GameCard`?**
  _High betweenness centrality (0.112) - this node is a cross-community bridge._
- **Are the 40 inferred relationships involving `Game` (e.g. with `.earned()` and `.push()`) actually correct?**
  _`Game` has 40 INFERRED edges - model-reasoned connections that need verification._
- **Should `.makeCase` be split into smaller, more focused modules?**
  _Cohesion score 0.05432595573440644 - nodes in this community are weakly interconnected._