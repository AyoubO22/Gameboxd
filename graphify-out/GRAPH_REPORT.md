# Graph Report - Gameboxd  (2026-12-24)

## Corpus Check
- 115 files · ~100,284 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 21 file(s) not represented in the graph (top: .ttf 5, .plist 3, (none) 2)

## Summary
- 2531 nodes · 5882 edges · 134 communities (109 shown, 25 thin omitted)
- Extraction: 89% EXTRACTED · 11% INFERRED · 0% AMBIGUOUS · INFERRED: 642 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `86e5cc21`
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
- .saveGameLists
- Decodable
- Kind
- .earned
- CodingKeys
- LinkPlatformSheet
- SpineFont
- CaseIterable
- .publish
- FileStore
- CodingKeys
- ShelfViews.swift
- .body
- AdditionalStatsView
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
- screenshots
- Context
- Gameboxd
- Achievement
- String
- FrontPrint
- CategoryFilterButton
- .saveGames
- CaseSolid
- String
- makeIsolatedStore
- MoodTag
- .body
- OnlineBackup
- SecurityManager
- StickerService
- String
- AchievementsView.swift
- GameStoreTests
- BackupContent
- SharedDataProvider
- TiltMotion
- .stickers
- FileStoreTests
- .body
- CodingKeys
- ShelfTip
- BacklogPickWidget
- StudioMark
- Kind
- SteamAchievementsSection
- ProfileSection
- NotificationsSettingsView
- GameShareCard
- XCTestCase
- PressableCardStyle
- GameStatus
- StarRating
- SortOption
- SteamServiceError
- Foundation
- AccountError
- CodingKeys
- TogglePlaySessionIntent
- SpineArt
- BackendConfig
- iCloudSyncView
- CGFloat
- ExportData
- GameCard
- Step
- StudioBackdrop
- CodingKey
- Font.TextStyle
- Barcode
- ViewStyle
- StatisticsView
- .init
- .swiftlint.yml
- CodingKeys
- .score
- HapticManager
- BacklogPickWidgetView
- CLAUDE.md
- start.sh

## God Nodes (most connected - your core abstractions)
1. `GameStore` - 206 edges
2. `Game` - 63 edges
3. `GameStatus` - 40 edges
4. `CachedAsyncImage` - 39 edges
5. `PlaySession` - 37 edges
6. `PlatformBand` - 35 edges
7. `ImportedGame` - 33 edges
8. `GameList` - 32 edges
9. `SocialService` - 29 edges
10. `ImageCache` - 29 edges

## Surprising Connections (you probably didn't know these)
- `Under the hood` --references--> `OnlineBackup`  [INFERRED]
  README.md → Gameboxd/Services/OnlineBackup.swift
- `Under the hood` --references--> `FileStore`  [INFERRED]
  README.md → Gameboxd/Services/FileStore.swift
- `Under the hood` --references--> `SecurityManager`  [INFERRED]
  README.md → Gameboxd/Services/SecurityManager.swift
- `.body` --calls--> `TogglePlaySessionIntent`  [INFERRED]
  GameboxdWidget/PlaySessionLiveActivity.swift → Gameboxd/Services/PlaySessionActivity.swift
- `makeIsolatedStore()` --calls--> `FileStore`  [INFERRED]
  GameboxdTests/GameStoreTests.swift → Gameboxd/Services/FileStore.swift

## Import Cycles
- None detected.

## Communities (134 total, 25 thin omitted)

### Community 0 - "CachedAsyncImage"
Cohesion: 0.16
Nodes (4): CachedAsyncImage, .body, ImageCache, .body

### Community 1 - ".makeCase"
Cohesion: 0.17
Nodes (10): ContactShadow, .body, GameBox3DView, GameBoxFactory, SeamStrip, .body, UIColor, .isLight (+2 more)

### Community 2 - "GameStore"
Cohesion: 0.06
Nodes (17): .lockedAchievements, .unlockedAchievements, DiscoverCache, GameStore, .achievementAlerts, StorageKeys, .averageRating, .backlog (+9 more)

### Community 3 - "GoalType"
Cohesion: 0.06
Nodes (33): GoalSuggestion, GoalSuggestions, GoalType, backlogCleared, .description, gamesCompleted, hoursPlayed, .icon (+25 more)

### Community 4 - "TimerManager"
Cohesion: 0.08
Nodes (17): TimerManager, .activityState, .elapsedMinutes, .formattedTime, SavedSession, PlayTimerOverlay, .body, .overlayBackground (+9 more)

### Community 5 - "UsernameSetupView"
Cohesion: 0.07
Nodes (14): FlowLayout, FlowResult, SearchEmptyStateView, .body, SearchResultRow, SearchView, .isPending, .query (+6 more)

### Community 6 - "Backend"
Cohesion: 0.10
Nodes (11): Backend, Empty, ErrorAnswer, Field, Page, .token, BackendError, .errorDescription (+3 more)

### Community 7 - "SteamService.swift"
Cohesion: 0.18
Nodes (17): SteamAchievement, SteamConfig, .isConfigured, SteamGame, .coverURL, .headerURL, .lastPlayedDate, SteamOwnedGames (+9 more)

### Community 8 - "ProfileView.swift"
Cohesion: 0.09
Nodes (27): GoalNotches, .body, MyListsSection, ProfileAvatar, .body, .emoji, .gameArt, ProfileBanner (+19 more)

### Community 9 - "ShelfViews.swift"
Cohesion: 0.13
Nodes (14): BlankFront, CaseContactShadow, .body, .body, Shelf, SpineFace, Ground, black (+6 more)

### Community 10 - "steps"
Cohesion: 0.07
Nodes (35): name, runs-on, steps, concurrency, cancel-in-progress, group, jobs, build-and-test (+27 more)

### Community 11 - "Game"
Cohesion: 0.11
Nodes (22): formatDuration(), Game, .artURL, .coverColor, .daysSinceStarted, .formattedPlayTime, .pegi, PlaySession (+14 more)

### Community 12 - ".body"
Cohesion: 0.05
Nodes (44): AboutSection, .body, .dash, .developer, .release, DetailSectionTitle, .body, ExpandableText (+36 more)

### Community 13 - "RemoteLibraryGame"
Cohesion: 0.09
Nodes (7): LibrarySync, LibraryChange, RemoteLibraryGame, .asGame, .gameStatus, .id, LibrarySyncTests

### Community 14 - "StatisticsView.swift"
Cohesion: 0.09
Nodes (30): Charts, ChartContainer, .body, .chartTitle, GamesPerMonthChart, .body, .monthlyData, GamingHabitsView (+22 more)

### Community 15 - "IGDBService"
Cohesion: 0.14
Nodes (9): IGDBService, Character, Game, .isConfigured, SearchResult, Cover, StickerArt, TokenResponse (+1 more)

### Community 16 - "SocialService"
Cohesion: 0.22
Nodes (4): SocialService, .hasLegacyPrivateChoice, .isSharing, .myId

### Community 17 - "DiaryView.swift"
Cohesion: 0.09
Nodes (22): CalendarDayCell, .body, .dayNumber, CustomCalendarView, .body, .daysInMonth, .monthTitle, DiaryCalendarView (+14 more)

### Community 18 - "View"
Cohesion: 0.17
Nodes (17): ComparisonCard, ComparisonCover, ComparisonValueCell, .body, GameComparisonView, .body, .bothSelected, .comparisonDivider (+9 more)

### Community 19 - "OnboardingView"
Cohesion: 0.14
Nodes (19): BigButton, .body, CaseFan, .body, Hint, .body, OnboardingView, .choices (+11 more)

### Community 20 - "SocialView"
Cohesion: 0.07
Nodes (35): AuthenticationServices, RemoteProfile, RemoteActivity, .body, ActivityRow, .body, .sentenceVerb, .verb (+27 more)

### Community 21 - "SleeveBack"
Cohesion: 0.16
Nodes (15): BackFeature, CaseSleeve, .body, PlaySticker, .shows, SleeveBack, .backdrop, .blurb (+7 more)

### Community 22 - "GameList"
Cohesion: 0.12
Nodes (21): GameList, .color, AddGameToListView, .availableGames, CreateListView, .body, .isEditing, ListDetailView (+13 more)

### Community 23 - "PlatformBand.Kind"
Cohesion: 0.09
Nodes (20): CaseFront, .insert, .panel, CaseOptics, CasePlastic, CaseSpec, .capHeight, .caseHeight (+12 more)

### Community 24 - "CGFloat"
Cohesion: 0.15
Nodes (14): CaseHeader, .body, PEGIBadge, .body, .color, PrintGrain, SpineHeader, .body (+6 more)

### Community 25 - "env"
Cohesion: 0.07
Nodes (26): description, required, env, ARCHIVE_PATH, EXPORT_PATH, KEYCHAIN, KEYCHAIN_PASSWORD, PROJECT (+18 more)

### Community 26 - "PlaySessionLiveActivity.swift"
Cohesion: 0.10
Nodes (13): ActivityKit, AppIntents, PlaySessionAttributes, ContentState, .isPaused, LockScreenView, .body, PauseButton (+5 more)

### Community 27 - "UserProfile"
Cohesion: 0.17
Nodes (11): UserProfile, .themeColor, EditProfileView, .body, .preview, .trimmedName, GameArtPicker, .body (+3 more)

### Community 28 - "Typography"
Cohesion: 0.20
Nodes (16): Typography, .body, .bodyLarge, .bodyMedium, .caption, .captionMedium, .glyph, .headline (+8 more)

### Community 29 - "EmptyState"
Cohesion: 0.15
Nodes (18): CoreText, CardStyle, EmptyState, .body, MetricCard, .body, PillSegmentedControl, .body (+10 more)

### Community 30 - ".saveUserProfile"
Cohesion: 0.12
Nodes (6): .games, .body, .body, ShowcasePicker, .body, .candidates

### Community 31 - "GameboxdApp"
Cohesion: 0.09
Nodes (3): GameboxdApp, NotificationDelegate, DemoShelf

### Community 32 - "GamingPlatform"
Cohesion: 0.13
Nodes (16): GamingPlatform, .accentColor, .color, .description, .icon, .id, playstation, .setupInstructions (+8 more)

### Community 33 - "StickerMaker"
Cohesion: 0.19
Nodes (3): StickerMaker, Cutout, Print

### Community 34 - "Codable"
Cohesion: 0.26
Nodes (16): Combine, RAWGConfig, .apiKey, RAWGDeveloper, RAWGEsrbRating, RAWGGame, RAWGGameDetail, RAWGGameResponse (+8 more)

### Community 35 - "AccountService"
Cohesion: 0.22
Nodes (5): AccountService, AuthAnswer, Availability, .isSignedIn, MailStatus

### Community 36 - ".body"
Cohesion: 0.12
Nodes (17): AdvancedFiltersSheet, .body, EmptyStateView, .body, .emptyMessage, FilterButton, .body, FilterChip (+9 more)

### Community 37 - "AuthView"
Cohesion: 0.13
Nodes (15): AuthSecureField, .body, AuthTextField, .body, AuthView, AlertContent, .body, .normalizedUsername (+7 more)

### Community 38 - "ImportedGame"
Cohesion: 0.15
Nodes (12): AddAllImportedButton, .body, AllImportedGamesView, .body, .filteredGames, ConnectedAccountCard, .body, ImportedGameRow (+4 more)

### Community 40 - ".saveGameLists"
Cohesion: 0.10
Nodes (3): .body, CustomTagsView, .body

### Community 41 - "Decodable"
Cohesion: 0.18
Nodes (10): IGDBCatalog, Entry, Company, Cover, Named, Shelf, newReleases, topRated (+2 more)

### Community 42 - "Kind"
Cohesion: 0.25
Nodes (8): Kind, added, completed, platinum, played, rated, reviewed, .verb

### Community 44 - "CodingKeys"
Cohesion: 0.10
Nodes (20): CodingKeys, backgroundImage, description, descriptionRaw, developers, esrbRating, genres, id (+12 more)

### Community 45 - "LinkPlatformSheet"
Cohesion: 0.27
Nodes (3): LinkPlatformSheet, .body, .playStationSignIn

### Community 46 - "SpineFont"
Cohesion: 0.17
Nodes (12): SpineFont, bigShoulders, compressed, futura, helvetica, Lines, nintendo, .tracking (+4 more)

### Community 47 - "CaseIterable"
Cohesion: 0.11
Nodes (17): BacklogPriority, .color, high, .icon, low, medium, .sortOrder, urgent (+9 more)

### Community 48 - ".publish"
Cohesion: 0.17
Nodes (4): Follow, NewActivity, SteamLinkResponse, RemoteImage

### Community 50 - "CodingKeys"
Cohesion: 0.11
Nodes (19): CodingKeys, backgroundImage, backgroundImageAdditional, descriptionRaw, developers, esrbRating, genres, id (+11 more)

### Community 51 - "ShelfViews.swift"
Cohesion: 0.10
Nodes (27): CaseCastShadow, .body, CaseFilm, .body, CaseInsert, .body, FilmReflection, GameSpine (+19 more)

### Community 52 - ".body"
Cohesion: 0.06
Nodes (21): APIKeyWarningView, .body, BacklogSuggestion, DiscoverView, .body, EndcapFeature, StoreShelf, StoreSticker (+13 more)

### Community 53 - "AdditionalStatsView"
Cohesion: 0.29
Nodes (6): AdditionalStatsView, .averagePlaytime, .body, .completionRate, StatRow, .body

### Community 54 - "SwiftUI"
Cohesion: 0.11
Nodes (12): AboutView, .body, AppIconPickerView, .body, DataInfoRow, .body, SettingsRow, .body (+4 more)

### Community 55 - "SteamSessionSuggestion"
Cohesion: 0.13
Nodes (6): SteamSessionSuggestion, SteamSync, SteamSyncRules, Plan, .body, SteamSyncTests

### Community 56 - "GameDetailView"
Cohesion: 0.24
Nodes (6): FaceOutCase, .body, .body, .body, .body, .body

### Community 57 - "GameboxdWidget.swift"
Cohesion: 0.17
Nodes (11): BacklogPickEntry, CurrentGameEntry, CurrentGameWidgetView, .body, .emptyView, formatPlayTime(), YearlyGoalEntry, .progress (+3 more)

### Community 58 - "StickerView"
Cohesion: 0.15
Nodes (9): CopiedBadge, .body, copyPNG(), HoloSheen, LockedStickerSlot, .body, StickerView, .art (+1 more)

### Community 59 - "CodingKeys"
Cohesion: 0.12
Nodes (17): CodingKeys, completedAt, completion, coverURL, gameId, genres, isFavorite, isSpoiler (+9 more)

### Community 60 - "AddPlaySessionView"
Cohesion: 0.18
Nodes (10): AddPlaySessionView, .body, .canSave, .gameHeader, GamePickerView, .body, .filteredGames, .body (+2 more)

### Community 61 - "LibraryView"
Cohesion: 0.24
Nodes (8): LibraryView, .activeFiltersCount, .availableGenres, .availablePlatforms, .availableYears, .filteredGames, .gameCountLabel, .shelfGames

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
Cohesion: 0.25
Nodes (3): BacklogPickProvider, CurrentGameProvider, YearlyGoalProvider

### Community 68 - "Achievement"
Cohesion: 0.14
Nodes (13): AchievementCategory, collection, completion, dedication, exploration, .icon, social, time (+5 more)

### Community 69 - "String"
Cohesion: 0.05
Nodes (30): NoRedirects, PlayStationConfig, .signInURL, PlayStationService, PlayStationServiceError, decodingError, .errorDescription, invalidNPSSO (+22 more)

### Community 70 - "FrontPrint"
Cohesion: 0.60
Nodes (3): FrontPrint, .body, .body

### Community 73 - "CaseSolid"
Cohesion: 0.20
Nodes (7): CaseMesh, ProfileStep, Stop, CaseSolid, .insertHeight, .panel, .spineRun

### Community 74 - "String"
Cohesion: 0.23
Nodes (7): ImportedGame, .completionPercentage, LinkedAccount, PlatformSyncResult, .isSuccess, .summary, .body

### Community 76 - "MoodTag"
Cohesion: 0.15
Nodes (13): MoodTag, addictive, beautiful, challenging, .color, emotional, fun, .icon (+5 more)

### Community 78 - "OnlineBackup"
Cohesion: 0.24
Nodes (4): OnlineBackup, .isOn, Record, State

### Community 79 - "SecurityManager"
Cohesion: 0.12
Nodes (10): SecurityManager, .isFormValid, SecurityManagerTests, Credits, Gameboxd, Getting started, Project status, Project structure (+2 more)

### Community 81 - "String"
Cohesion: 0.32
Nodes (4): SteamAchievementInfo, SteamPlayerSummary, SteamRequest, SteamService

### Community 82 - "AchievementsView.swift"
Cohesion: 0.16
Nodes (15): AchievementCard, .body, .color, achievementColor(), AchievementDetailSheet, .body, .color, AchievementProgressHeader (+7 more)

### Community 84 - "BackupContent"
Cohesion: 0.27
Nodes (3): CryptoKit, BackupContent, OnlineBackupTests

### Community 85 - "SharedDataProvider"
Cohesion: 0.29
Nodes (4): SharedDataProvider, Keys, Snapshot, WidgetGame

### Community 86 - "TiltMotion"
Cohesion: 0.28
Nodes (5): CoreMotion, TiltMotion, .body, .body, Observation

### Community 87 - ".stickers"
Cohesion: 0.30
Nodes (6): .body, albumEntries(), StickerAlbumSection, .body, StickerAlbumView, .body

### Community 89 - ".body"
Cohesion: 0.21
Nodes (10): AchievementToast, .body, ContentView, .body, Achievement, .progressPercentage, AchievementsView, .filteredAchievements (+2 more)

### Community 90 - "CodingKeys"
Cohesion: 0.18
Nodes (11): CodingKeys, createdAt, expand, gameCoverURL, gameTitle, id, kind, minutes (+3 more)

### Community 91 - "ShelfTip"
Cohesion: 0.15
Nodes (10): EnvironmentValues, ShelfTip, .image, .message, .title, SpinCaseTip, .image, .message (+2 more)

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
Cohesion: 0.28
Nodes (3): SteamAchievementsSection, .body, SteamSuggestionsBanner

### Community 96 - "ProfileSection"
Cohesion: 0.29
Nodes (7): ProfileSection, .icon, .id, lists, stickers, .title, year

### Community 97 - "NotificationsSettingsView"
Cohesion: 0.33
Nodes (4): NotificationsSettingsView, .body, .notificationStatusColor, .notificationStatusText

### Community 98 - "GameShareCard"
Cohesion: 0.11
Nodes (12): ShareSheet, GameShareCard, .backgroundColor, .body, .textColor, ShareCardView, .body, ShareCardStyle (+4 more)

### Community 101 - "GameStatus"
Cohesion: 0.22
Nodes (9): GameStatus, .color, completed, .icon, none, platinum, playing, shelved (+1 more)

### Community 103 - "SortOption"
Cohesion: 0.29
Nodes (7): SortOption, playtime, priority, rating, recent, title, year

### Community 104 - "SteamServiceError"
Cohesion: 0.22
Nodes (9): SteamServiceError, decodingError, .errorDescription, invalidSteamId, networkError, noGamesFound, notConfigured, profilePrivate (+1 more)

### Community 106 - "AccountError"
Cohesion: 0.11
Nodes (11): AccountError, confirmEmail, .errorDescription, invalidUsername, message, noMailServer, notConfigured, usernameTaken (+3 more)

### Community 107 - "CodingKeys"
Cohesion: 0.25
Nodes (8): CodingKeys, avatarURL, bio, displayName, id, isPublic, steamId, username

### Community 108 - "TogglePlaySessionIntent"
Cohesion: 0.25
Nodes (3): PlaySessionControl, TogglePlaySessionIntent, .body

### Community 109 - "SpineArt"
Cohesion: 0.13
Nodes (11): CoreImage, CoreImage.CIFilterBuiltins, UIColor, SleeveGeometry, SpineArt, .cost, SpineCut, SpineCutter (+3 more)

### Community 110 - "BackendConfig"
Cohesion: 0.40
Nodes (3): BackendConfig, .isConfigured, .url

### Community 111 - "iCloudSyncView"
Cohesion: 0.17
Nodes (9): iCloudSyncView, .body, SyncStatus, .color, error, .icon, idle, success (+1 more)

### Community 112 - "CGFloat"
Cohesion: 0.47
Nodes (4): DS, Radius, Spacing, SpinePrintKey

### Community 114 - "GameCard"
Cohesion: 0.40
Nodes (4): CompactGameCard, .body, GameCard, .body

### Community 115 - "Step"
Cohesion: 0.40
Nodes (5): Step, done, pick, status, welcome

### Community 117 - "CodingKey"
Cohesion: 0.29
Nodes (7): Author, CodingKeys, displayName, username, Expand, CodingKeys, user

### Community 120 - "Barcode"
Cohesion: 0.67
Nodes (3): Barcode, .body, .smallPrint

### Community 122 - "ViewStyle"
Cohesion: 0.33
Nodes (6): ViewStyle, grid, .icon, .label, list, shelf

### Community 123 - "StatisticsView"
Cohesion: 0.14
Nodes (14): ChartTypeButton, .body, StatisticsView, ChartType, byGenre, byPlatform, byRating, byStatus (+6 more)

### Community 127 - ".swiftlint.yml"
Cohesion: 0.40
Nodes (4): disabled_rules, excluded, included, opt_in_rules

### Community 129 - "CodingKeys"
Cohesion: 0.40
Nodes (4): CodingKeys, accountId, earnedTrophies, trophyLevel

### Community 130 - ".score"
Cohesion: 0.20
Nodes (4): Color, metacriticColor(), Colors, .body

### Community 131 - "HapticManager"
Cohesion: 0.29
Nodes (3): HapticManager, RealityKit, UIKit

### Community 132 - "BacklogPickWidgetView"
Cohesion: 0.67
Nodes (3): BacklogPickWidgetView, .body, .emptyView

## Knowledge Gaps
- **460 isolated node(s):** `.body`, `.isConfigured`, `.errorDescription`, `.serverId`, `played` (+455 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 772 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **25 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `GameStore` connect `GameStore` to `GoalType`, `ProfileView.swift`, `Game`, `.body`, `RemoteLibraryGame`, `DiaryView.swift`, `GameList`, `UserProfile`, `.saveUserProfile`, `GameboxdApp`, `GamingPlatform`, `.body`, `ImportedGame`, `.saveGameLists`, `LinkPlatformSheet`, `FileStore`, `.body`, `SwiftUI`, `SteamSessionSuggestion`, `GameDetailView`, `AddPlaySessionView`, `LibraryView`, `Sticker`, `Achievement`, `.saveGames`, `String`, `makeIsolatedStore`, `OnlineBackup`, `GameStoreTests`, `BackupContent`, `SharedDataProvider`, `.stickers`, `FileStoreTests`, `.body`, `iCloudSyncView`, `ExportData`, `StatisticsView`?**
  _High betweenness centrality (0.140) - this node is a cross-community bridge._
- **Are the 39 inferred relationships involving `GameStore` (e.g. with `.body` and `.recentlyUnlocked`) actually correct?**
  _`GameStore` has 39 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.body`, `.isConfigured`, `.errorDescription` to the rest of the system?**
  _460 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `GameStore` be split into smaller, more focused modules?**
  _Cohesion score 0.06458635703918723 - nodes in this community are weakly interconnected._
- **Why does `SwiftUI` connect `SwiftUI` to `.makeCase`, `GoalType`, `TimerManager`, `UsernameSetupView`, `ProfileView.swift`, `Game`, `.body`, `RemoteLibraryGame`, `StatisticsView.swift`, `DiaryView.swift`, `View`, `OnboardingView`, `SocialView`, `SleeveBack`, `GameList`, `PlatformBand.Kind`, `CGFloat`, `PlaySessionLiveActivity.swift`, `UserProfile`, `EmptyState`, `GameboxdApp`, `Codable`, `.body`, `AuthView`, `ImportedGame`, `ShelfViews.swift`, `.body`, `GameboxdWidget.swift`, `StickerView`, `Achievement`, `String`, `AchievementsView.swift`, `.stickers`, `.body`, `ShelfTip`, `SteamAchievementsSection`, `GameShareCard`, `StarRating`, `SpineArt`, `GameCard`, `.score`?**
  _High betweenness centrality (0.083) - this node is a cross-community bridge._
- **Are the 40 inferred relationships involving `Game` (e.g. with `.earned()` and `.push()`) actually correct?**
  _`Game` has 40 INFERRED edges - model-reasoned connections that need verification._
- **Should `GoalType` be split into smaller, more focused modules?**
  _Cohesion score 0.061979648473635525 - nodes in this community are weakly interconnected._