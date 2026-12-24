# Graph Report - Gameboxd  (2026-12-24)

## Corpus Check
- 117 files · ~100,466 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 21 file(s) not represented in the graph (top: .ttf 5, .plist 3, (none) 2)

## Summary
- 2535 nodes · 5891 edges · 146 communities (112 shown, 34 thin omitted)
- Extraction: 89% EXTRACTED · 11% INFERRED · 0% AMBIGUOUS · INFERRED: 641 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `f4ae0d08`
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
- .distinct
- ProfileView.swift
- ShelfViews.swift
- steps
- Game
- .body
- LibrarySync
- GamesPerMonthChart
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
- .saveGameLists
- Decodable
- RemoteActivity
- .earned
- CodingKeys
- LinkPlatformSheet
- SpineFont
- CaseIterable
- .url
- FileStore
- CodingKeys
- ShelfViews.swift
- .body
- StatisticsView.swift
- SwiftUI
- Codable
- GameDetailView
- CurrentGameWidgetView
- StickerView
- CodingKeys
- AddPlaySessionView
- LibraryView
- lib.js
- Sticker
- ComparisonSubRatingRow
- screenshots
- Context
- Gameboxd
- Achievement
- PlayStationService.swift
- PlatformBand
- AchievementsView
- UUID
- SwiftUI
- String
- makeIsolatedStore
- MoodTag
- PlayTimerOverlay
- OnlineBackup
- SecurityManager
- StickerService
- GameDetailHeader
- AchievementsView.swift
- GameStoreTests
- BackupContent
- SharedDataProvider
- RecommendationsView
- .stickers
- FileStoreTests
- .body
- CodingKeys
- ShelfTip
- BacklogPickWidget
- Style
- Kind
- String
- ProfileSection
- NotificationsSettingsView
- GameShareCard
- XCTestCase
- PressableCardStyle
- GameStatus
- StarRating
- Section
- PSNTokenStore
- Foundation
- AccountError
- CodingKeys
- TogglePlaySessionIntent
- NoRedirects
- BackendConfig
- iCloudSyncView
- ZoomableImage
- PlaySession
- GameCard
- Step
- StudioBackdrop
- LibrarySyncTests
- PlayStationService
- Barcode
- RemoteLibraryGame
- ViewStyle
- ChartType
- PSNGameTitle
- PlayStationServiceError
- PlaySessionAttributes
- .swiftlint.yml
- AchievementCategory
- CodingKeys
- .score
- HapticManager
- BacklogPickWidgetView
- ShareSheet
- CLAUDE.md
- start.sh
- .stop
- Gameboxd
- PlankTop
- BackendDecodingTests
- StatPeriod
- PlayStationConfig

## God Nodes (most connected - your core abstractions)
1. `GameStore` - 206 edges
2. `Game` - 63 edges
3. `GameStatus` - 40 edges
4. `CachedAsyncImage` - 39 edges
5. `PlaySession` - 37 edges
6. `PlatformBand` - 35 edges
7. `ImportedGame` - 33 edges
8. `GameList` - 32 edges
9. `ImageCache` - 29 edges
10. `RemoteLibraryGame` - 29 edges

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

## Communities (146 total, 34 thin omitted)

### Community 0 - "CachedAsyncImage"
Cohesion: 0.07
Nodes (17): CoreImage, CoreImage.CIFilterBuiltins, CachedAsyncImage, ImageCache, UIColor, Color, metacriticColor(), SleeveGeometry (+9 more)

### Community 1 - ".makeCase"
Cohesion: 0.05
Nodes (25): CoreMotion, TiltMotion, CaseMesh, ProfileStep, Stop, CaseSolid, .insertHeight, .panel (+17 more)

### Community 2 - "GameStore"
Cohesion: 0.08
Nodes (16): .lockedAchievements, .unlockedAchievements, DiscoverCache, GameStore, .achievementAlerts, StorageKeys, .averageRating, .backlog (+8 more)

### Community 3 - "GoalType"
Cohesion: 0.06
Nodes (33): GoalSuggestion, GoalSuggestions, GoalType, backlogCleared, .description, gamesCompleted, hoursPlayed, .icon (+25 more)

### Community 4 - "TimerManager"
Cohesion: 0.18
Nodes (6): TimerManager, .activityState, .elapsedMinutes, .formattedTime, SavedSession, .pauseResumeButton

### Community 5 - "UsernameSetupView"
Cohesion: 0.06
Nodes (17): MainTabView, .body, SessionAccessoryModifier, FlowLayout, FlowResult, SearchEmptyStateView, .body, SearchResultRow (+9 more)

### Community 6 - "Backend"
Cohesion: 0.12
Nodes (9): Backend, ErrorAnswer, Field, Page, .token, BackendError, .errorDescription, TokenStore (+1 more)

### Community 8 - "ProfileView.swift"
Cohesion: 0.07
Nodes (33): GoalNotches, .body, ListDetailViewFromProfile, .gamesInList, ListPreviewCard, .body, MyListsSection, .body (+25 more)

### Community 9 - "ShelfViews.swift"
Cohesion: 0.21
Nodes (6): SpineFace, Ground, black, nintendoRed, solid, wrap

### Community 10 - "steps"
Cohesion: 0.07
Nodes (35): name, runs-on, steps, concurrency, cancel-in-progress, group, jobs, build-and-test (+27 more)

### Community 11 - "Game"
Cohesion: 0.15
Nodes (15): formatDuration(), Game, .artURL, .coverColor, .daysSinceStarted, .formattedPlayTime, .pegi, GameList (+7 more)

### Community 12 - ".body"
Cohesion: 0.10
Nodes (26): AboutSection, .body, .dash, .developer, .release, DetailSectionTitle, .body, ExpandableText (+18 more)

### Community 14 - "GamesPerMonthChart"
Cohesion: 0.17
Nodes (13): .body, GamesPerMonthChart, .body, .monthlyData, GenreChart, .body, .genreData, RatingChart (+5 more)

### Community 15 - "IGDBService"
Cohesion: 0.14
Nodes (9): Empty, IGDBService, Character, Game, .isConfigured, SearchResult, Cover, StickerArt (+1 more)

### Community 16 - "SocialService"
Cohesion: 0.09
Nodes (14): Follow, NewFollow, SocialService, .hasLegacyPrivateChoice, .isSharing, .myId, SteamLinkResponse, .body (+6 more)

### Community 17 - "DiaryView.swift"
Cohesion: 0.09
Nodes (22): Date, .monthTitle, CalendarDayCell, .body, .dayNumber, CustomCalendarView, .body, .daysInMonth (+14 more)

### Community 18 - "View"
Cohesion: 0.16
Nodes (18): ComparisonCard, ComparisonCover, ComparisonValueCell, .body, GameComparisonView, .body, .bothSelected, .comparisonDivider (+10 more)

### Community 19 - "OnboardingView"
Cohesion: 0.14
Nodes (19): BigButton, .body, CaseFan, .body, Hint, .body, OnboardingView, .choices (+11 more)

### Community 20 - "SocialView"
Cohesion: 0.09
Nodes (29): AuthenticationServices, ActivityRow, .body, .sentenceVerb, .verb, .who, FollowButton, NowPlayingStrip (+21 more)

### Community 21 - "SleeveBack"
Cohesion: 0.13
Nodes (17): BackFeature, CaseSleeve, .body, PlaySticker, .body, .shows, SleeveBack, .backdrop (+9 more)

### Community 22 - "GameList"
Cohesion: 0.12
Nodes (13): AddGameToListView, .availableGames, .body, CreateListView, .body, .isEditing, ListDetailView, .body (+5 more)

### Community 23 - "PlatformBand.Kind"
Cohesion: 0.12
Nodes (14): CaseFront, .insert, .panel, CaseOptics, CasePlastic, CaseSpec, PlatformBand.Kind, .isDVD (+6 more)

### Community 24 - "CGFloat"
Cohesion: 0.13
Nodes (17): CaseHeader, .body, PEGIBadge, .body, .color, PrintGrain, SpineHeader, .body (+9 more)

### Community 25 - "env"
Cohesion: 0.07
Nodes (26): description, required, env, ARCHIVE_PATH, EXPORT_PATH, KEYCHAIN, KEYCHAIN_PASSWORD, PROJECT (+18 more)

### Community 26 - "PlaySessionLiveActivity.swift"
Cohesion: 0.14
Nodes (9): ActivityKit, Color, LockScreenView, .body, PauseButton, PlaySessionLiveActivity, .body, SessionTimeText (+1 more)

### Community 27 - "UserProfile"
Cohesion: 0.13
Nodes (15): UserProfile, AvatarKind, emoji, game, photo, .themeColor, EditProfileView, .body (+7 more)

### Community 28 - "Typography"
Cohesion: 0.17
Nodes (19): DS, Radius, Spacing, Typography, .body, .bodyLarge, .bodyMedium, .caption (+11 more)

### Community 29 - "EmptyState"
Cohesion: 0.12
Nodes (20): CoreText, CardStyle, EmptyState, .body, Font.TextStyle, .uiKit, MetricCard, .body (+12 more)

### Community 30 - ".saveUserProfile"
Cohesion: 0.14
Nodes (6): .games, .body, ShowcasePicker, .body, .candidates, .signedOut

### Community 31 - "GameboxdApp"
Cohesion: 0.10
Nodes (3): GameboxdApp, NotificationDelegate, DemoShelf

### Community 32 - "GamingPlatform"
Cohesion: 0.11
Nodes (21): GamingPlatform, .accentColor, .color, .description, .icon, .id, playstation, .setupInstructions (+13 more)

### Community 33 - "StickerMaker"
Cohesion: 0.19
Nodes (3): StickerMaker, Cutout, Print

### Community 34 - "Codable"
Cohesion: 0.26
Nodes (16): Combine, RAWGConfig, .apiKey, RAWGDeveloper, RAWGEsrbRating, RAWGGame, RAWGGameDetail, RAWGGameResponse (+8 more)

### Community 35 - "AccountService"
Cohesion: 0.20
Nodes (6): AccountService, AuthAnswer, Availability, .isSignedIn, MailStatus, RemoteProfile

### Community 36 - ".body"
Cohesion: 0.13
Nodes (16): AdvancedFiltersSheet, .body, EmptyStateView, .body, .emptyMessage, FilterButton, FilterChip, .body (+8 more)

### Community 37 - "AuthView"
Cohesion: 0.11
Nodes (16): AuthSecureField, .body, AuthTextField, .body, AuthView, AlertContent, .body, .isFormValid (+8 more)

### Community 38 - "ImportedGame"
Cohesion: 0.12
Nodes (14): ImportedGame, .completionPercentage, .formattedPlaytime, AddAllImportedButton, .body, AllImportedGamesView, .body, .filteredGames (+6 more)

### Community 39 - "RAWGService"
Cohesion: 0.15
Nodes (7): Shelf, newReleases, topRated, trending, upcoming, RAWGService, .hasValidAPIKey

### Community 41 - "Decodable"
Cohesion: 0.26
Nodes (5): IGDBCatalog, Entry, Company, Cover, Named

### Community 42 - "RemoteActivity"
Cohesion: 0.13
Nodes (15): NewActivity, RemoteActivity, Author, CodingKeys, displayName, username, Expand, Kind (+7 more)

### Community 44 - "CodingKeys"
Cohesion: 0.10
Nodes (20): CodingKeys, backgroundImage, description, descriptionRaw, developers, esrbRating, genres, id (+12 more)

### Community 45 - "LinkPlatformSheet"
Cohesion: 0.27
Nodes (3): LinkPlatformSheet, .body, .playStationSignIn

### Community 46 - "SpineFont"
Cohesion: 0.16
Nodes (12): SpineFont, bigShoulders, compressed, futura, helvetica, Lines, nintendo, .tracking (+4 more)

### Community 47 - "CaseIterable"
Cohesion: 0.11
Nodes (17): BacklogPriority, .color, high, .icon, low, medium, .sortOrder, urgent (+9 more)

### Community 50 - "CodingKeys"
Cohesion: 0.11
Nodes (19): CodingKeys, backgroundImage, backgroundImageAdditional, descriptionRaw, developers, esrbRating, genres, id (+11 more)

### Community 51 - "ShelfViews.swift"
Cohesion: 0.15
Nodes (23): CaseCap, CaseCastShadow, .body, CaseContactShadow, .body, CaseFilm, .body, CaseInsert (+15 more)

### Community 52 - ".body"
Cohesion: 0.17
Nodes (9): APIKeyWarningView, .body, BacklogSuggestion, DiscoverView, .body, EndcapFeature, StoreShelf, StoreSticker (+1 more)

### Community 53 - "StatisticsView.swift"
Cohesion: 0.19
Nodes (14): Charts, AdditionalStatsView, .body, .completionRate, ChartContainer, .chartTitle, ChartTypeButton, .body (+6 more)

### Community 54 - "SwiftUI"
Cohesion: 0.18
Nodes (10): AboutView, .body, AppIconPickerView, .body, DataInfoRow, .body, SettingsRow, .body (+2 more)

### Community 55 - "Codable"
Cohesion: 0.05
Nodes (39): SteamAchievement, SteamAchievementInfo, SteamConfig, .isConfigured, SteamGame, .coverURL, .headerURL, .lastPlayedDate (+31 more)

### Community 56 - "GameDetailView"
Cohesion: 0.16
Nodes (11): FaceOutCase, .body, .body, .body, .body, GameDetailView, .hasUnsavedChanges, .isInLibrary (+3 more)

### Community 57 - "CurrentGameWidgetView"
Cohesion: 0.33
Nodes (4): CurrentGameWidgetView, .body, .emptyView, formatPlayTime()

### Community 58 - "StickerView"
Cohesion: 0.14
Nodes (10): CopiedBadge, .body, copyPNG(), HoloSheen, LockedStickerSlot, .body, StickerView, .art (+2 more)

### Community 59 - "CodingKeys"
Cohesion: 0.12
Nodes (17): CodingKeys, completedAt, completion, coverURL, gameId, genres, isFavorite, isSpoiler (+9 more)

### Community 60 - "AddPlaySessionView"
Cohesion: 0.24
Nodes (7): AddPlaySessionView, .body, .canSave, .gameHeader, GamePickerView, .body, .filteredGames

### Community 61 - "LibraryView"
Cohesion: 0.13
Nodes (15): LibraryView, .activeFiltersCount, .availableGenres, .availablePlatforms, .availableYears, .filteredGames, .gameCountLabel, .shelfGames (+7 more)

### Community 62 - "lib.js"
Cohesion: 0.23
Nodes (13): baseURL(), callbackURL(), env(), igdb(), igdbToken(), LIBRARY_FIELDS, makeState(), query() (+5 more)

### Community 63 - "Sticker"
Cohesion: 0.14
Nodes (12): Sticker, .hasArt, .isHolo, .isOutOfArt, Reason, completed, .isPlaytime, .label (+4 more)

### Community 64 - "ComparisonSubRatingRow"
Cohesion: 0.15
Nodes (13): ComparisonSubRatingRow, .body, .leftIsWinner, .rightIsWinner, PickerSide, .id, left, right (+5 more)

### Community 65 - "screenshots"
Cohesion: 0.09
Nodes (22): RAWG_API_KEY, jobs, screenshots, name, on, pull_request, workflow_dispatch, contents (+14 more)

### Community 66 - "Context"
Cohesion: 0.19
Nodes (7): BacklogPickEntry, BacklogPickProvider, CurrentGameEntry, CurrentGameProvider, YearlyGoalEntry, .progress, YearlyGoalProvider

### Community 68 - "Achievement"
Cohesion: 0.22
Nodes (7): Achievement, .progressPercentage, AchievementDefinition, AchievementDefinitions, CustomTag, .color, GameNotification

### Community 69 - "PlayStationService.swift"
Cohesion: 0.25
Nodes (9): PSNPlayedTitle, Concept, PSNPlayedTitlesResponse, PSNTrophyCounts, .total, PSNTrophyListResponse, Trophy, PSNTrophySummaryResponse (+1 more)

### Community 70 - "PlatformBand"
Cohesion: 0.20
Nodes (9): .capHeight, .caseHeight, .spineCorner, .spineWidth, FrontPrint, .body, PlatformBand, BlankFront (+1 more)

### Community 71 - "AchievementsView"
Cohesion: 0.14
Nodes (10): AchievementProgressHeader, .body, .progress, AchievementsView, .body, .filteredAchievements, .recentlyUnlocked, .unlockedCount (+2 more)

### Community 73 - "SwiftUI"
Cohesion: 0.19
Nodes (4): EnvironmentValues, SwiftUI, TipKit, UserNotifications

### Community 74 - "String"
Cohesion: 0.18
Nodes (12): GamingHabitsView, .body, .favoritePlatform, .mostPlayedGenre, HabitCard, .body, PlatformChart, .body (+4 more)

### Community 76 - "MoodTag"
Cohesion: 0.15
Nodes (13): MoodTag, addictive, beautiful, challenging, .color, emotional, fun, .icon (+5 more)

### Community 77 - "PlayTimerOverlay"
Cohesion: 0.20
Nodes (7): PlayTimerOverlay, .body, .overlayBackground, .overlayBorder, .stopButton, SessionAccessory, .body

### Community 78 - "OnlineBackup"
Cohesion: 0.20
Nodes (4): OnlineBackup, .isOn, Record, State

### Community 79 - "SecurityManager"
Cohesion: 0.22
Nodes (3): SecurityManager, SecurityManagerTests, Under the hood

### Community 81 - "GameDetailHeader"
Cohesion: 0.16
Nodes (10): AddToListSheet, .body, GameDetailHeader, .subtitle, ShotIndex, PlatformPicker, .band, .choices (+2 more)

### Community 82 - "AchievementsView.swift"
Cohesion: 0.24
Nodes (11): AchievementCard, .body, .color, achievementColor(), AchievementDetailSheet, .body, .color, RecentAchievementBadge (+3 more)

### Community 85 - "SharedDataProvider"
Cohesion: 0.29
Nodes (4): SharedDataProvider, Keys, Snapshot, WidgetGame

### Community 86 - "RecommendationsView"
Cohesion: 0.23
Nodes (9): LoadingRecommendationsView, .body, RecommendationGameCard, .body, RecommendationSection, RecommendationSectionView, .body, RecommendationsView (+1 more)

### Community 87 - ".stickers"
Cohesion: 0.30
Nodes (6): .body, albumEntries(), StickerAlbumSection, .body, StickerAlbumView, .body

### Community 89 - ".body"
Cohesion: 0.25
Nodes (4): AchievementToast, .body, ContentView, .body

### Community 90 - "CodingKeys"
Cohesion: 0.14
Nodes (13): CodingKeys, createdAt, expand, gameCoverURL, gameTitle, id, kind, minutes (+5 more)

### Community 91 - "ShelfTip"
Cohesion: 0.22
Nodes (8): ShelfTip, .image, .message, .title, SpinCaseTip, .image, .message, .title

### Community 92 - "BacklogPickWidget"
Cohesion: 0.18
Nodes (12): BacklogPickWidget, .body, CurrentGameWidget, .body, GameboxdWidgets, .body, YearlyGoalWidget, .body (+4 more)

### Community 93 - "Style"
Cohesion: 0.40
Nodes (5): Style, name, nintendo, playstationStudios, xboxGameStudios

### Community 94 - "Kind"
Cohesion: 0.20
Nodes (10): Kind, mac, mobile, pc, ps4, ps5, switch1, switch2 (+2 more)

### Community 95 - "String"
Cohesion: 0.19
Nodes (3): PSNLibrary, PSNUserProfileResponse, Avatar

### Community 96 - "ProfileSection"
Cohesion: 0.29
Nodes (7): ProfileSection, .icon, .id, lists, stickers, .title, year

### Community 97 - "NotificationsSettingsView"
Cohesion: 0.33
Nodes (4): NotificationsSettingsView, .body, .notificationStatusColor, .notificationStatusText

### Community 98 - "GameShareCard"
Cohesion: 0.16
Nodes (10): GameShareCard, .backgroundColor, .body, .textColor, ShareCardView, ShareCardStyle, dark, gradient (+2 more)

### Community 101 - "GameStatus"
Cohesion: 0.20
Nodes (10): GameStatus, .color, completed, .icon, none, platinum, playing, shelved (+2 more)

### Community 103 - "Section"
Cohesion: 0.24
Nodes (8): ShelfLibrary, .body, Section, .sections, ShelfLight, .body, ShelfWall, .body

### Community 105 - "Foundation"
Cohesion: 0.20
Nodes (3): CryptoKit, Foundation, Locale

### Community 106 - "AccountError"
Cohesion: 0.22
Nodes (8): AccountError, confirmEmail, .errorDescription, invalidUsername, message, noMailServer, notConfigured, usernameTaken

### Community 107 - "CodingKeys"
Cohesion: 0.25
Nodes (8): CodingKeys, avatarURL, bio, displayName, id, isPublic, steamId, username

### Community 108 - "TogglePlaySessionIntent"
Cohesion: 0.22
Nodes (4): AppIntents, PlaySessionControl, TogglePlaySessionIntent, .body

### Community 110 - "BackendConfig"
Cohesion: 0.40
Nodes (3): BackendConfig, .isConfigured, .url

### Community 111 - "iCloudSyncView"
Cohesion: 0.17
Nodes (9): iCloudSyncView, .body, SyncStatus, .color, error, .icon, idle, success (+1 more)

### Community 112 - "ZoomableImage"
Cohesion: 0.26
Nodes (5): ScreenshotStrip, ScreenshotViewer, .body, ZoomableImage, .body

### Community 113 - "PlaySession"
Cohesion: 0.19
Nodes (9): PlaySession, .gameCoverColor, ExportData, PlaySessionCard, .body, .dateLabel, PlaySessionDetailView, .body (+1 more)

### Community 114 - "GameCard"
Cohesion: 0.33
Nodes (5): CompactGameCard, .body, GameCard, .body, .body

### Community 115 - "Step"
Cohesion: 0.40
Nodes (5): Step, done, pick, status, welcome

### Community 118 - "PlayStationService"
Cohesion: 0.33
Nodes (3): PlayStationService, TokenResponse, PSNProfileResponse

### Community 120 - "Barcode"
Cohesion: 0.67
Nodes (3): Barcode, .body, .smallPrint

### Community 121 - "RemoteLibraryGame"
Cohesion: 0.24
Nodes (4): RemoteLibraryGame, .asGame, .gameStatus, .id

### Community 122 - "ViewStyle"
Cohesion: 0.33
Nodes (6): ViewStyle, grid, .icon, .label, list, shelf

### Community 123 - "ChartType"
Cohesion: 0.33
Nodes (6): ChartType, byGenre, byPlatform, byRating, byStatus, gamesPerMonth

### Community 125 - "PlayStationServiceError"
Cohesion: 0.22
Nodes (9): PlayStationServiceError, decodingError, .errorDescription, invalidNPSSO, networkError, notSignedIn, rateLimited, signInFailed (+1 more)

### Community 126 - "PlaySessionAttributes"
Cohesion: 0.25
Nodes (3): PlaySessionAttributes, ContentState, .isPaused

### Community 127 - ".swiftlint.yml"
Cohesion: 0.40
Nodes (4): disabled_rules, excluded, included, opt_in_rules

### Community 128 - "AchievementCategory"
Cohesion: 0.25
Nodes (8): AchievementCategory, collection, completion, dedication, exploration, .icon, social, time

### Community 129 - "CodingKeys"
Cohesion: 0.50
Nodes (4): CodingKeys, accountId, earnedTrophies, trophyLevel

### Community 132 - "BacklogPickWidgetView"
Cohesion: 0.67
Nodes (3): BacklogPickWidgetView, .body, .emptyView

### Community 141 - "Gameboxd"
Cohesion: 0.29
Nodes (6): Credits, Gameboxd, Getting started, Project status, Project structure, What it does

### Community 142 - "PlankTop"
Cohesion: 0.40
Nodes (4): PlankTop, .body, ShelfPlank, .body

### Community 144 - "StatPeriod"
Cohesion: 0.50
Nodes (4): StatPeriod, allTime, month, year

## Knowledge Gaps
- **461 isolated node(s):** `.monthTitle`, `list`, `calendar`, `.body`, `.body` (+456 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 774 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **34 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `GameStore` connect `GameStore` to `GoalType`, `.distinct`, `ProfileView.swift`, `Game`, `LibrarySync`, `DiaryView.swift`, `GameList`, `UserProfile`, `.saveUserProfile`, `GameboxdApp`, `GamingPlatform`, `.body`, `ImportedGame`, `.saveGameLists`, `LinkPlatformSheet`, `FileStore`, `.body`, `StatisticsView.swift`, `Codable`, `GameDetailView`, `AddPlaySessionView`, `LibraryView`, `Sticker`, `Achievement`, `AchievementsView`, `UUID`, `SwiftUI`, `makeIsolatedStore`, `OnlineBackup`, `GameStoreTests`, `BackupContent`, `SharedDataProvider`, `RecommendationsView`, `.stickers`, `FileStoreTests`, `.body`, `Foundation`, `iCloudSyncView`, `PlaySession`?**
  _High betweenness centrality (0.159) - this node is a cross-community bridge._
- **Are the 39 inferred relationships involving `GameStore` (e.g. with `.body` and `.recentlyUnlocked`) actually correct?**
  _`GameStore` has 39 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.monthTitle`, `list`, `calendar` to the rest of the system?**
  _461 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `CachedAsyncImage` be split into smaller, more focused modules?**
  _Cohesion score 0.06790890269151138 - nodes in this community are weakly interconnected._
- **Why does `SwiftUI` connect `SwiftUI` to `CachedAsyncImage`, `.makeCase`, `GoalType`, `UsernameSetupView`, `ProfileView.swift`, `Game`, `.body`, `LibrarySync`, `DiaryView.swift`, `View`, `OnboardingView`, `SocialView`, `SleeveBack`, `GameList`, `PlatformBand.Kind`, `CGFloat`, `PlaySessionLiveActivity.swift`, `UserProfile`, `EmptyState`, `GameboxdApp`, `GamingPlatform`, `Codable`, `.body`, `AuthView`, `ImportedGame`, `ShelfViews.swift`, `.body`, `StatisticsView.swift`, `SwiftUI`, `Codable`, `StickerView`, `Achievement`, `PlayTimerOverlay`, `GameDetailHeader`, `AchievementsView.swift`, `RecommendationsView`, `.stickers`, `.body`, `BacklogPickWidget`, `GameShareCard`, `StarRating`, `GameCard`?**
  _High betweenness centrality (0.103) - this node is a cross-community bridge._
- **Are the 40 inferred relationships involving `Game` (e.g. with `.earned()` and `.push()`) actually correct?**
  _`Game` has 40 INFERRED edges - model-reasoned connections that need verification._
- **Should `.makeCase` be split into smaller, more focused modules?**
  _Cohesion score 0.053208137715179966 - nodes in this community are weakly interconnected._