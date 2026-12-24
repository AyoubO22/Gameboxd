# Graph Report - Gameboxd  (2026-12-24)

## Corpus Check
- 122 files · ~102,675 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 21 file(s) not represented in the graph (top: .ttf 5, .plist 3, (none) 2)

## Summary
- 2600 nodes · 5990 edges · 136 communities (104 shown, 32 thin omitted)
- Extraction: 90% EXTRACTED · 10% INFERRED · 0% AMBIGUOUS · INFERRED: 591 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `56fdd237`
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
- Ground
- steps
- Game
- GameDetailSections.swift
- UUID
- .body
- IGDBService
- SocialService
- DiaryView.swift
- View
- OnboardingView
- SocialView
- SleeveBack
- GameList
- CaseFront
- CGFloat
- env
- PlaySessionLiveActivity.swift
- UserProfile
- GameShareCard
- Typography
- Achievement
- GameboxdApp
- GamingPlatform
- StickerMaker
- EmptyState
- AccountService
- LibraryView
- AuthView
- ImportedGame
- Codable
- .saveGames
- Decodable
- String
- .earned
- CodingKeys
- LinkPlatformSheet
- SpineFont
- CaseIterable
- FileStore
- StatisticsView.swift
- ShelfViews.swift
- RecommendationsView
- GamesPerMonthChart
- SwiftUI
- Plan
- GameDetailView
- CurrentGameWidgetView
- StickerView
- CodingKeys
- AboutSection
- BackupContent
- lib.js
- Sticker
- ComparisonSubRatingRow
- screenshots
- Context
- Gameboxd
- .url
- PlayStationService.swift
- PlatformBand
- CasePrint.swift
- AddPlaySessionView
- SwiftUI
- Game
- makeIsolatedStore
- MoodTag
- ListDetailViewFromProfile
- OnlineBackup
- SteamAchievementsSection
- StickerService
- GameDetailHeader
- SteamSessionSuggestion
- GameStoreTests
- PlatformChart
- SharedDataProvider
- .stickers
- FileStoreTests
- CustomTagsView
- CodingKeys
- ShelfTip
- BacklogPickWidget
- StudioMark
- Kind
- String
- ChartType
- NotificationsSettingsView
- StarRow
- TiltMotion
- GameStatus
- NoRedirects
- Section
- PSNTokenStore
- Foundation
- Kind
- CodingKeys
- .body
- NoRedirects
- SortOption
- iCloudSyncView
- ZoomableImage
- ShareSheet
- PlankTop
- CodingKeys
- StudioBackdrop
- GamingHabitsView
- PlayStationService
- Barcode
- .init
- StatPeriod
- 4_half_stars.js
- AvatarKind
- PlayStationServiceError
- PlaySessionAttributes
- .swiftlint.yml
- AppInfo.swift
- BacklogPickWidgetView
- CLAUDE.md
- start.sh
- .distinct

## God Nodes (most connected - your core abstractions)
1. `GameStore` - 175 edges
2. `Game` - 69 edges
3. `GameStatus` - 41 edges
4. `PlatformBand` - 41 edges
5. `CachedAsyncImage` - 39 edges
6. `PlaySession` - 38 edges
7. `ImportedGame` - 33 edges
8. `GameList` - 32 edges
9. `RemoteLibraryGame` - 31 edges
10. `ImageCache` - 29 edges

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

## Communities (136 total, 32 thin omitted)

### Community 0 - "CachedAsyncImage"
Cohesion: 0.06
Nodes (19): CoreImage, CoreImage.CIFilterBuiltins, CachedAsyncImage, ImageCache, UIColor, Color, metacriticColor(), SleeveGeometry (+11 more)

### Community 1 - ".makeCase"
Cohesion: 0.05
Nodes (29): CaseMesh, ProfileStep, Stop, CaseSolid, .insertHeight, .panel, .spineRun, CasePlastic (+21 more)

### Community 2 - "GameStore"
Cohesion: 0.07
Nodes (15): .lockedAchievements, .unlockedAchievements, GameStore, .achievementAlerts, StorageKeys, .averageRating, .backlog, .completedThisYear (+7 more)

### Community 3 - "GoalType"
Cohesion: 0.06
Nodes (33): GoalSuggestion, GoalSuggestions, GoalType, backlogCleared, .description, gamesCompleted, hoursPlayed, .icon (+25 more)

### Community 4 - "TimerManager"
Cohesion: 0.09
Nodes (14): TimerManager, .activityState, .elapsedMinutes, .formattedTime, SavedSession, PlayTimerOverlay, .body, .overlayBackground (+6 more)

### Community 5 - "UsernameSetupView"
Cohesion: 0.07
Nodes (14): FlowLayout, FlowResult, SearchEmptyStateView, .body, SearchResultRow, SearchView, .isPending, .query (+6 more)

### Community 6 - "Backend"
Cohesion: 0.07
Nodes (21): AccountError, confirmEmail, .errorDescription, invalidUsername, message, noMailServer, notConfigured, usernameTaken (+13 more)

### Community 7 - "ShelfPosterLayout"
Cohesion: 0.12
Nodes (8): ShelfPoster, .body, ShelfPosterLayout, ShelfPosterView, .body, .facts, .title, ShelfPosterTests

### Community 8 - "ProfileView.swift"
Cohesion: 0.08
Nodes (31): .preview, GameStore, .accountPhotoURL, GoalNotches, .body, MyListsSection, ProfileAvatar, .body (+23 more)

### Community 9 - "Ground"
Cohesion: 0.40
Nodes (5): Ground, black, nintendoRed, solid, wrap

### Community 10 - "steps"
Cohesion: 0.07
Nodes (35): name, runs-on, steps, concurrency, cancel-in-progress, group, jobs, build-and-test (+27 more)

### Community 11 - "Game"
Cohesion: 0.10
Nodes (29): BacklogPriority, .color, high, .icon, low, medium, .sortOrder, urgent (+21 more)

### Community 12 - "GameDetailSections.swift"
Cohesion: 0.13
Nodes (18): DetailSectionTitle, .body, GameJournalSection, .body, PlayDetailsSection, .body, ReviewSection, .body (+10 more)

### Community 13 - "UUID"
Cohesion: 0.08
Nodes (7): LibrarySync, LibraryChange, RemoteLibraryGame, .asGame, .id, NewFollow, LibrarySyncTests

### Community 14 - ".body"
Cohesion: 0.15
Nodes (16): PressableCardStyle, AdvancedFiltersSheet, .body, EmptyStateView, .emptyMessage, FilterButton, .body, FilterChip (+8 more)

### Community 15 - "IGDBService"
Cohesion: 0.14
Nodes (8): IGDBService, Character, Game, .isConfigured, SearchResult, Cover, StickerArt, IGDBServiceTests

### Community 16 - "SocialService"
Cohesion: 0.17
Nodes (6): SocialService, .hasLegacyPrivateChoice, .isSharing, .myId, .body, .body

### Community 17 - "DiaryView.swift"
Cohesion: 0.08
Nodes (30): PlaySession, .gameCoverColor, Date, .monthTitle, CalendarDayCell, .body, .dayNumber, CustomCalendarView (+22 more)

### Community 18 - "View"
Cohesion: 0.15
Nodes (19): ComparisonCard, ComparisonCover, ComparisonValueCell, .body, GameComparisonView, .body, .bothSelected, .comparisonDivider (+11 more)

### Community 19 - "OnboardingView"
Cohesion: 0.10
Nodes (25): BigButton, .body, CaseFan, .body, Hint, .body, OnboardingView, .body (+17 more)

### Community 20 - "SocialView"
Cohesion: 0.08
Nodes (34): AuthenticationServices, RemoteProfile, .body, .body, ActivityRow, .body, .sentenceVerb, .verb (+26 more)

### Community 21 - "SleeveBack"
Cohesion: 0.14
Nodes (17): BackFeature, CaseSleeve, .body, PlaySticker, .body, .shows, SleeveBack, .backdrop (+9 more)

### Community 22 - "GameList"
Cohesion: 0.15
Nodes (15): GameList, .color, AddGameToListView, .availableGames, CreateListView, .body, .isEditing, ListDetailView (+7 more)

### Community 23 - "CaseFront"
Cohesion: 0.15
Nodes (10): CaseFront, .insert, .panel, CaseOptics, CaseFilm, .body, CaseInsert, .body (+2 more)

### Community 24 - "CGFloat"
Cohesion: 0.21
Nodes (8): CaseHeader, .body, FrontPrint, PEGIBadge, .body, .color, .body, .body

### Community 25 - "env"
Cohesion: 0.07
Nodes (26): description, required, env, ARCHIVE_PATH, EXPORT_PATH, KEYCHAIN, KEYCHAIN_PASSWORD, PROJECT (+18 more)

### Community 26 - "PlaySessionLiveActivity.swift"
Cohesion: 0.11
Nodes (12): ActivityKit, AppIntents, PlaySessionAttributes, PlaySessionControl, TogglePlaySessionIntent, LockScreenView, .body, PauseButton (+4 more)

### Community 27 - "UserProfile"
Cohesion: 0.14
Nodes (10): UserProfile, .themeColor, EditProfileView, .body, .trimmedName, GameArtPicker, .body, PlatformChip (+2 more)

### Community 28 - "GameShareCard"
Cohesion: 0.16
Nodes (11): GameShareCard, .backgroundColor, .body, .textColor, ShareCardView, .body, ShareCardStyle, dark (+3 more)

### Community 29 - "Typography"
Cohesion: 0.08
Nodes (32): DS, Colors, Radius, Spacing, Typography, .body, .bodyLarge, .bodyMedium (+24 more)

### Community 30 - "Achievement"
Cohesion: 0.05
Nodes (39): AchievementToast, .body, ContentView, .body, Achievement, .progressPercentage, AchievementCategory, collection (+31 more)

### Community 32 - "GamingPlatform"
Cohesion: 0.11
Nodes (20): GamingPlatform, .accentColor, .color, .description, .icon, .id, playstation, .setupInstructions (+12 more)

### Community 33 - "StickerMaker"
Cohesion: 0.19
Nodes (3): StickerMaker, Cutout, Print

### Community 34 - "EmptyState"
Cohesion: 0.14
Nodes (19): CoreText, EmptyState, .body, Font.TextStyle, .uiKit, MetricCard, .body, PillSegmentedControl (+11 more)

### Community 35 - "AccountService"
Cohesion: 0.22
Nodes (5): AccountService, AuthAnswer, Availability, .isSignedIn, MailStatus

### Community 36 - "LibraryView"
Cohesion: 0.14
Nodes (14): LibraryView, .activeFiltersCount, .availableGenres, .availablePlatforms, .availableYears, .filteredGames, .gameCountLabel, .shelfGames (+6 more)

### Community 37 - "AuthView"
Cohesion: 0.14
Nodes (15): AuthSecureField, .body, AuthTextField, .body, AuthView, AlertContent, .body, .normalizedUsername (+7 more)

### Community 38 - "ImportedGame"
Cohesion: 0.16
Nodes (13): ImportedGame, .completionPercentage, AddAllImportedButton, .body, AllImportedGamesView, .body, .filteredGames, ConnectedAccountCard (+5 more)

### Community 39 - "Codable"
Cohesion: 0.05
Nodes (54): Combine, IGDBCatalog, Shelf, newReleases, topRated, trending, upcoming, RAWGConfig (+46 more)

### Community 41 - "Decodable"
Cohesion: 0.24
Nodes (5): Entry, Company, Cover, Named, SteamLinkResponse

### Community 42 - "String"
Cohesion: 0.44
Nodes (3): Follow, NewActivity, RemoteActivity

### Community 44 - "CodingKeys"
Cohesion: 0.04
Nodes (44): CodingKeys, backgroundImage, description, descriptionRaw, developers, esrbRating, genres, id (+36 more)

### Community 45 - "LinkPlatformSheet"
Cohesion: 0.20
Nodes (4): .body, LinkPlatformSheet, .body, .playStationSignIn

### Community 46 - "SpineFont"
Cohesion: 0.19
Nodes (10): SpineFont, bigShoulders, compressed, futura, helvetica, Lines, nintendo, .tracking (+2 more)

### Community 47 - "CaseIterable"
Cohesion: 0.18
Nodes (10): ProfileSection, .icon, .id, lists, stickers, .title, year, DiaryViewMode (+2 more)

### Community 50 - "StatisticsView.swift"
Cohesion: 0.21
Nodes (14): Charts, AdditionalStatsView, .body, .completionRate, ChartContainer, .chartTitle, ChartTypeButton, .body (+6 more)

### Community 51 - "ShelfViews.swift"
Cohesion: 0.14
Nodes (19): BlankFront, .body, CaseCap, CaseCastShadow, .body, CaseContactShadow, .body, FilmReflection (+11 more)

### Community 52 - "RecommendationsView"
Cohesion: 0.21
Nodes (10): LoadingRecommendationsView, .body, RecommendationGameCard, .body, .isInLibrary, RecommendationSection, RecommendationSectionView, .body (+2 more)

### Community 53 - "GamesPerMonthChart"
Cohesion: 0.15
Nodes (13): .body, GamesPerMonthChart, .body, .monthlyData, GenreChart, .body, .genreData, RatingChart (+5 more)

### Community 54 - "SwiftUI"
Cohesion: 0.15
Nodes (10): AboutView, .body, AppIconPickerView, .body, DataInfoRow, .body, SettingsRow, .body (+2 more)

### Community 55 - "Plan"
Cohesion: 0.14
Nodes (5): SteamSync, SteamSyncRules, Plan, .unverifiedSteamId, SteamSyncTests

### Community 56 - "GameDetailView"
Cohesion: 0.26
Nodes (8): FaceOutCase, .body, .shelf, .body, GameDetailView, .hasUnsavedChanges, .isInLibrary, .body

### Community 57 - "CurrentGameWidgetView"
Cohesion: 0.33
Nodes (4): CurrentGameWidgetView, .body, .emptyView, formatPlayTime()

### Community 58 - "StickerView"
Cohesion: 0.14
Nodes (11): CopiedBadge, .body, copyPNG(), HoloSheen, LockedStickerSlot, .body, StickerView, .art (+3 more)

### Community 59 - "CodingKeys"
Cohesion: 0.12
Nodes (17): CodingKeys, completedAt, completion, coverURL, gameId, genres, isFavorite, isSpoiler (+9 more)

### Community 60 - "AboutSection"
Cohesion: 0.24
Nodes (8): AboutSection, .body, .dash, .developer, .release, ExpandableText, .body, .isTruncated

### Community 61 - "BackupContent"
Cohesion: 0.19
Nodes (5): CustomTag, .color, BackupContent, ExportData, OnlineBackupTests

### Community 62 - "lib.js"
Cohesion: 0.23
Nodes (13): baseURL(), callbackURL(), env(), igdb(), igdbToken(), LIBRARY_FIELDS, makeState(), query() (+5 more)

### Community 63 - "Sticker"
Cohesion: 0.20
Nodes (8): Reason, completed, .isPlaytime, .label, platinum, playtime, rated, reviewed

### Community 64 - "ComparisonSubRatingRow"
Cohesion: 0.17
Nodes (11): ComparisonSubRatingRow, .body, .leftIsWinner, .rightIsWinner, PickerSide, .id, left, right (+3 more)

### Community 65 - "screenshots"
Cohesion: 0.09
Nodes (22): RAWG_API_KEY, jobs, screenshots, name, on, pull_request, workflow_dispatch, contents (+14 more)

### Community 66 - "Context"
Cohesion: 0.20
Nodes (7): BacklogPickEntry, BacklogPickProvider, CurrentGameEntry, CurrentGameProvider, YearlyGoalEntry, .progress, YearlyGoalProvider

### Community 67 - "Gameboxd"
Cohesion: 0.16
Nodes (4): Gameboxd, AppLocaleTests, BackendDecodingTests, XCTest

### Community 69 - "PlayStationService.swift"
Cohesion: 0.21
Nodes (13): PSNGameListResponse, PSNGameTitle, PSNPlayedTitle, Concept, PSNPlayedTitlesResponse, PSNTrophyCounts, .total, PSNTrophyListResponse (+5 more)

### Community 70 - "PlatformBand"
Cohesion: 0.18
Nodes (8): .capHeight, .caseHeight, .spineCorner, .spineWidth, SpineHeader, .body, PlatformBand, .body

### Community 71 - "CasePrint.swift"
Cohesion: 0.24
Nodes (7): PrintGrain, .body, SwitchMark, .body, XboxSphere, .body, .cross

### Community 72 - "AddPlaySessionView"
Cohesion: 0.22
Nodes (7): AddPlaySessionView, .body, .canSave, .gameHeader, GamePickerView, .body, .filteredGames

### Community 75 - "makeIsolatedStore"
Cohesion: 0.15
Nodes (3): AccountSpacesTests, makeIsolatedStore(), PSNLibraryTests

### Community 76 - "MoodTag"
Cohesion: 0.15
Nodes (13): MoodTag, addictive, beautiful, challenging, .color, emotional, fun, .icon (+5 more)

### Community 77 - "ListDetailViewFromProfile"
Cohesion: 0.20
Nodes (9): ListDetailViewFromProfile, .body, .gamesInList, ListPreviewCard, .body, .body, ShowcasePicker, .body (+1 more)

### Community 78 - "OnlineBackup"
Cohesion: 0.07
Nodes (15): CryptoKit, OnlineBackup, .isOn, Record, State, SecurityManager, .isFormValid, SecurityManagerTests (+7 more)

### Community 79 - "SteamAchievementsSection"
Cohesion: 0.28
Nodes (3): SteamAchievementsSection, .body, SteamSuggestionsBanner

### Community 81 - "GameDetailHeader"
Cohesion: 0.13
Nodes (12): AddToListSheet, .body, GameDetailHeader, .ratingLabel, .subtitle, ShotIndex, PlatformPicker, .band (+4 more)

### Community 84 - "PlatformChart"
Cohesion: 0.28
Nodes (6): PlatformChart, .body, .platformData, SummaryCard, .body, .body

### Community 85 - "SharedDataProvider"
Cohesion: 0.23
Nodes (5): SharedDataProvider, Keys, Snapshot, WidgetGame, WidgetKit

### Community 87 - ".stickers"
Cohesion: 0.20
Nodes (9): Sticker, .hasArt, .isHolo, .isOutOfArt, albumEntries(), StickerAlbumSection, .body, StickerAlbumView (+1 more)

### Community 90 - "CodingKeys"
Cohesion: 0.18
Nodes (11): CodingKeys, createdAt, expand, gameCoverURL, gameTitle, id, kind, minutes (+3 more)

### Community 91 - "ShelfTip"
Cohesion: 0.16
Nodes (9): EnvironmentValues, ShelfTip, .image, .message, .title, SpinCaseTip, .image, .message (+1 more)

### Community 92 - "BacklogPickWidget"
Cohesion: 0.17
Nodes (12): BacklogPickWidget, .body, CurrentGameWidget, .body, GameboxdWidgets, .body, YearlyGoalWidget, .body (+4 more)

### Community 93 - "StudioMark"
Cohesion: 0.22
Nodes (8): StudioMark, .body, .nintendo, Style, name, nintendo, playstationStudios, xboxGameStudios

### Community 94 - "Kind"
Cohesion: 0.20
Nodes (10): Kind, mac, mobile, pc, ps4, ps5, switch1, switch2 (+2 more)

### Community 95 - "String"
Cohesion: 0.21
Nodes (3): PSNLibrary, PSNUserProfileResponse, Avatar

### Community 96 - "ChartType"
Cohesion: 0.33
Nodes (6): ChartType, byGenre, byPlatform, byRating, byStatus, gamesPerMonth

### Community 97 - "NotificationsSettingsView"
Cohesion: 0.33
Nodes (4): NotificationsSettingsView, .body, .notificationStatusColor, .notificationStatusText

### Community 98 - "StarRow"
Cohesion: 0.09
Nodes (14): CompactGameCard, .body, GameCard, .body, StarRating, .body, .shown, .step (+6 more)

### Community 99 - "TiltMotion"
Cohesion: 0.29
Nodes (4): CoreMotion, TiltMotion, .body, Observation

### Community 101 - "GameStatus"
Cohesion: 0.17
Nodes (10): GameStatus, .color, completed, .icon, none, platinum, playing, shelved (+2 more)

### Community 103 - "Section"
Cohesion: 0.18
Nodes (11): GameSpine, ShelfLabel, .body, ShelfLibrary, .body, Section, .sections, ShelfLight (+3 more)

### Community 106 - "Kind"
Cohesion: 0.25
Nodes (8): Kind, added, completed, platinum, played, rated, reviewed, .verb

### Community 107 - "CodingKeys"
Cohesion: 0.25
Nodes (8): CodingKeys, avatarURL, bio, displayName, id, isPublic, steamId, username

### Community 108 - ".body"
Cohesion: 0.16
Nodes (4): CardStyle, MainTabView, .body, SessionAccessoryModifier

### Community 110 - "SortOption"
Cohesion: 0.29
Nodes (7): SortOption, playtime, priority, rating, recent, title, year

### Community 111 - "iCloudSyncView"
Cohesion: 0.19
Nodes (9): iCloudSyncView, .body, SyncStatus, .color, error, .icon, idle, success (+1 more)

### Community 112 - "ZoomableImage"
Cohesion: 0.36
Nodes (4): ScreenshotViewer, .body, ZoomableImage, .body

### Community 114 - "PlankTop"
Cohesion: 0.40
Nodes (4): PlankTop, .body, ShelfPlank, .body

### Community 115 - "CodingKeys"
Cohesion: 0.50
Nodes (4): CodingKeys, accountId, earnedTrophies, trophyLevel

### Community 117 - "GamingHabitsView"
Cohesion: 0.33
Nodes (6): GamingHabitsView, .body, .favoritePlatform, .mostPlayedGenre, HabitCard, .body

### Community 118 - "PlayStationService"
Cohesion: 0.14
Nodes (4): PlayStationConfig, .signInURL, PlayStationService, TokenResponse

### Community 120 - "Barcode"
Cohesion: 0.67
Nodes (3): Barcode, .body, .smallPrint

### Community 122 - "StatPeriod"
Cohesion: 0.50
Nodes (4): StatPeriod, allTime, month, year

### Community 124 - "AvatarKind"
Cohesion: 0.50
Nodes (4): AvatarKind, emoji, game, photo

### Community 125 - "PlayStationServiceError"
Cohesion: 0.16
Nodes (10): PlayStationServiceError, decodingError, .errorDescription, invalidNPSSO, networkError, notSignedIn, rateLimited, signInFailed (+2 more)

### Community 127 - ".swiftlint.yml"
Cohesion: 0.40
Nodes (4): disabled_rules, excluded, included, opt_in_rules

### Community 132 - "BacklogPickWidgetView"
Cohesion: 0.67
Nodes (3): BacklogPickWidgetView, .body, .emptyView

## Knowledge Gaps
- **481 isolated node(s):** `id`, `username`, `bio`, `displayName`, `avatarURL` (+476 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 806 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **32 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `GameStore` connect `GameStore` to `GoalType`, `ProfileView.swift`, `Game`, `UUID`, `DiaryView.swift`, `GameList`, `UserProfile`, `Achievement`, `GameboxdApp`, `GamingPlatform`, `ImportedGame`, `Codable`, `.saveGames`, `LinkPlatformSheet`, `.load`, `FileStore`, `Plan`, `BackupContent`, `SwiftUI`, `Game`, `makeIsolatedStore`, `OnlineBackup`, `SteamSessionSuggestion`, `GameStoreTests`, `SharedDataProvider`, `.refreshPlayStationGames`, `.stickers`, `FileStoreTests`, `GameStatus`, `.distinct`?**
  _High betweenness centrality (0.135) - this node is a cross-community bridge._
- **Are the 15 inferred relationships involving `GameStore` (e.g. with `.recentlyUnlocked` and `.unlockedCount`) actually correct?**
  _`GameStore` has 15 INFERRED edges - model-reasoned connections that need verification._
- **What connects `id`, `username`, `bio` to the rest of the system?**
  _481 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `CachedAsyncImage` be split into smaller, more focused modules?**
  _Cohesion score 0.0649452269170579 - nodes in this community are weakly interconnected._
- **Why does `SwiftUI` connect `SwiftUI` to `CachedAsyncImage`, `.makeCase`, `GoalType`, `TimerManager`, `UsernameSetupView`, `ShelfPosterLayout`, `ProfileView.swift`, `Game`, `GameDetailSections.swift`, `UUID`, `.body`, `DiaryView.swift`, `View`, `OnboardingView`, `SocialView`, `SleeveBack`, `GameList`, `PlaySessionLiveActivity.swift`, `UserProfile`, `GameShareCard`, `Typography`, `Achievement`, `GameboxdApp`, `GamingPlatform`, `EmptyState`, `AuthView`, `ImportedGame`, `Codable`, `StatisticsView.swift`, `ShelfViews.swift`, `RecommendationsView`, `SwiftUI`, `StickerView`, `Context`, `CasePrint.swift`, `SteamAchievementsSection`, `GameDetailHeader`, `.stickers`, `ShelfTip`, `StarRow`, `.body`?**
  _High betweenness centrality (0.089) - this node is a cross-community bridge._
- **Are the 45 inferred relationships involving `Game` (e.g. with `.earned()` and `.push()`) actually correct?**
  _`Game` has 45 INFERRED edges - model-reasoned connections that need verification._
- **Should `.makeCase` be split into smaller, more focused modules?**
  _Cohesion score 0.05153153153153153 - nodes in this community are weakly interconnected._