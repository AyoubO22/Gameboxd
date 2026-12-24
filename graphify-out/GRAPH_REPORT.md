# Graph Report - Gameboxd  (2026-12-24)

## Corpus Check
- 121 files · ~102,611 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 21 file(s) not represented in the graph (top: .ttf 5, .plist 3, (none) 2)

## Summary
- 2598 nodes · 6011 edges · 136 communities (101 shown, 35 thin omitted)
- Extraction: 90% EXTRACTED · 10% INFERRED · 0% AMBIGUOUS · INFERRED: 613 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `b22f17a3`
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
- ShelfViews.swift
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
- PlatformBand.Kind
- CGFloat
- env
- PlaySessionLiveActivity.swift
- UserProfile
- GameShareCard
- Typography
- AchievementsView.swift
- GameboxdApp
- GamingPlatform
- StickerMaker
- Achievement
- AccountService
- LibraryView
- AuthView
- ImportedGame
- Codable
- Decodable
- RemoteActivity
- .earned
- CodingKeys
- LinkPlatformSheet
- SpineFont
- CaseIterable
- FileStore
- CodingKeys
- ShelfViews.swift
- .body
- StatisticsView.swift
- SwiftUI
- SteamService.swift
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
- AchievementCategory
- PlayStationService.swift
- PlatformBand
- GamingPlatform
- .saveGameLists
- SwiftUI
- Game
- makeIsolatedStore
- MoodTag
- PSNGameTitle
- OnlineBackup
- SecurityManager
- StickerService
- GameDetailHeader
- SteamSessionSuggestion
- GameStoreTests
- .body
- SharedDataProvider
- .stickers
- FileStoreTests
- .merge
- CodingKeys
- ShelfTip
- BacklogPickWidget
- StudioMark
- Kind
- String
- ChartType
- NotificationsSettingsView
- StarRow
- XCTestCase
- GameStatus
- CategoryFilterButton
- Section
- PSNTokenStore
- Foundation
- AccountError
- CodingKeys
- .body
- NoRedirects
- BackendConfig
- iCloudSyncView
- ZoomableImage
- ExportData
- CodingKey
- CodingKeys
- StudioBackdrop
- .pick
- PlayStationService
- Barcode
- .init
- StatPeriod
- 4_half_stars.js
- PlayStationServiceError
- PlaySessionAttributes
- .swiftlint.yml
- HapticManager
- BacklogPickWidgetView
- CLAUDE.md
- start.sh
- .games
- PlayStationConfig

## God Nodes (most connected - your core abstractions)
1. `GameStore` - 178 edges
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

## Communities (136 total, 35 thin omitted)

### Community 0 - "CachedAsyncImage"
Cohesion: 0.06
Nodes (19): CoreImage, CoreImage.CIFilterBuiltins, CachedAsyncImage, ImageCache, UIColor, Color, metacriticColor(), SleeveGeometry (+11 more)

### Community 1 - ".makeCase"
Cohesion: 0.05
Nodes (24): CoreMotion, TiltMotion, CaseMesh, ProfileStep, Stop, CaseSolid, .insertHeight, .panel (+16 more)

### Community 2 - "GameStore"
Cohesion: 0.07
Nodes (17): .lockedAchievements, .unlockedAchievements, DiscoverCache, GameStore, .achievementAlerts, StorageKeys, .averageRating, .backlog (+9 more)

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
Cohesion: 0.13
Nodes (7): Backend, Page, .token, BackendError, .errorDescription, TokenStore, .query

### Community 7 - "ShelfPosterLayout"
Cohesion: 0.13
Nodes (8): ShelfPoster, .body, ShelfPosterLayout, ShelfPosterView, .body, .facts, .title, ShelfPosterTests

### Community 8 - "ProfileView.swift"
Cohesion: 0.07
Nodes (36): .preview, GameStore, .accountPhotoURL, GoalNotches, .body, ListDetailViewFromProfile, .gamesInList, ListPreviewCard (+28 more)

### Community 9 - "ShelfViews.swift"
Cohesion: 0.18
Nodes (7): BlankFront, SpineFace, Ground, black, nintendoRed, solid, wrap

### Community 10 - "steps"
Cohesion: 0.07
Nodes (35): name, runs-on, steps, concurrency, cancel-in-progress, group, jobs, build-and-test (+27 more)

### Community 11 - "Game"
Cohesion: 0.11
Nodes (27): BacklogPriority, .color, high, .icon, low, medium, .sortOrder, urgent (+19 more)

### Community 12 - "GameDetailSections.swift"
Cohesion: 0.18
Nodes (13): DetailSectionTitle, .body, GameJournalSection, .body, ReviewSection, .body, StatusStrip, .body (+5 more)

### Community 13 - "UUID"
Cohesion: 0.09
Nodes (9): UUID, .serverId, LibrarySync, LibraryChange, RemoteLibraryGame, .asGame, .gameStatus, .id (+1 more)

### Community 14 - ".body"
Cohesion: 0.15
Nodes (17): AdvancedFiltersSheet, .body, EmptyStateView, .body, .emptyMessage, FilterButton, .body, FilterChip (+9 more)

### Community 15 - "IGDBService"
Cohesion: 0.14
Nodes (8): IGDBService, Character, Game, .isConfigured, SearchResult, Cover, StickerArt, IGDBServiceTests

### Community 16 - "SocialService"
Cohesion: 0.14
Nodes (9): SocialService, .hasLegacyPrivateChoice, .isSharing, .myId, .body, .body, .body, .content (+1 more)

### Community 17 - "DiaryView.swift"
Cohesion: 0.07
Nodes (33): AddPlaySessionView, .body, .canSave, .gameHeader, CalendarDayCell, .body, .dayNumber, CustomCalendarView (+25 more)

### Community 18 - "View"
Cohesion: 0.15
Nodes (18): ComparisonCard, ComparisonCover, ComparisonValueCell, .body, GameComparisonView, .body, .bothSelected, .comparisonDivider (+10 more)

### Community 19 - "OnboardingView"
Cohesion: 0.11
Nodes (24): BigButton, .body, CaseFan, .body, Hint, .body, OnboardingView, .choices (+16 more)

### Community 20 - "SocialView"
Cohesion: 0.09
Nodes (28): AuthenticationServices, ActivityRow, .body, .sentenceVerb, .verb, .who, FollowButton, NowPlayingStrip (+20 more)

### Community 21 - "SleeveBack"
Cohesion: 0.15
Nodes (16): BackFeature, CaseSleeve, .body, PlaySticker, .body, .shows, SleeveBack, .backdrop (+8 more)

### Community 22 - "GameList"
Cohesion: 0.15
Nodes (12): AddGameToListView, .availableGames, CreateListView, .body, .isEditing, ListDetailView, .games, ListRowView (+4 more)

### Community 23 - "PlatformBand.Kind"
Cohesion: 0.12
Nodes (13): CaseFront, .insert, .panel, CaseOptics, CasePlastic, CaseSpec, PlatformBand.Kind, .isDVD (+5 more)

### Community 24 - "CGFloat"
Cohesion: 0.15
Nodes (14): CaseHeader, .body, PEGIBadge, .body, .color, PrintGrain, SpineHeader, .body (+6 more)

### Community 25 - "env"
Cohesion: 0.07
Nodes (26): description, required, env, ARCHIVE_PATH, EXPORT_PATH, KEYCHAIN, KEYCHAIN_PASSWORD, PROJECT (+18 more)

### Community 26 - "PlaySessionLiveActivity.swift"
Cohesion: 0.11
Nodes (12): ActivityKit, AppIntents, PlaySessionAttributes, PlaySessionControl, TogglePlaySessionIntent, LockScreenView, .body, PauseButton (+4 more)

### Community 27 - "UserProfile"
Cohesion: 0.13
Nodes (14): UserProfile, AvatarKind, emoji, game, photo, .themeColor, EditProfileView, .body (+6 more)

### Community 28 - "GameShareCard"
Cohesion: 0.11
Nodes (12): ShareSheet, GameShareCard, .backgroundColor, .body, .textColor, ShareCardView, .body, ShareCardStyle (+4 more)

### Community 29 - "Typography"
Cohesion: 0.06
Nodes (40): CoreText, CardStyle, DS, Colors, Radius, Spacing, Typography, .body (+32 more)

### Community 30 - "AchievementsView.swift"
Cohesion: 0.16
Nodes (15): AchievementCard, .body, .color, achievementColor(), AchievementDetailSheet, .body, .color, AchievementProgressHeader (+7 more)

### Community 32 - "GamingPlatform"
Cohesion: 0.18
Nodes (8): LinkedAccount, PlatformSyncResult, .isSuccess, .summary, LinkedAccountsView, .body, .connectedAccountsSection, .headerSection

### Community 33 - "StickerMaker"
Cohesion: 0.19
Nodes (3): StickerMaker, Cutout, Print

### Community 34 - "Achievement"
Cohesion: 0.21
Nodes (10): AchievementToast, .body, ContentView, .body, Achievement, .progressPercentage, AchievementsView, .filteredAchievements (+2 more)

### Community 35 - "AccountService"
Cohesion: 0.25
Nodes (6): AccountService, AuthAnswer, Availability, .isSignedIn, MailStatus, RemoteProfile

### Community 36 - "LibraryView"
Cohesion: 0.09
Nodes (21): LibraryView, .activeFiltersCount, .availableGenres, .availablePlatforms, .availableYears, .filteredGames, .gameCountLabel, .shelfGames (+13 more)

### Community 37 - "AuthView"
Cohesion: 0.12
Nodes (16): AuthSecureField, .body, AuthTextField, .body, AuthView, AlertContent, .body, .isFormValid (+8 more)

### Community 38 - "ImportedGame"
Cohesion: 0.19
Nodes (11): AddAllImportedButton, .body, AllImportedGamesView, .body, .filteredGames, ConnectedAccountCard, .body, ImportedGameRow (+3 more)

### Community 39 - "Codable"
Cohesion: 0.12
Nodes (24): Combine, IGDBCatalog, Shelf, newReleases, topRated, trending, upcoming, RAWGConfig (+16 more)

### Community 41 - "Decodable"
Cohesion: 0.18
Nodes (8): Empty, ErrorAnswer, Field, Entry, Company, Cover, Named, SteamLinkResponse

### Community 42 - "RemoteActivity"
Cohesion: 0.17
Nodes (12): Follow, NewActivity, NewFollow, RemoteActivity, Kind, added, completed, platinum (+4 more)

### Community 44 - "CodingKeys"
Cohesion: 0.10
Nodes (20): CodingKeys, backgroundImage, description, descriptionRaw, developers, esrbRating, genres, id (+12 more)

### Community 45 - "LinkPlatformSheet"
Cohesion: 0.24
Nodes (3): LinkPlatformSheet, .body, .playStationSignIn

### Community 46 - "SpineFont"
Cohesion: 0.19
Nodes (10): SpineFont, bigShoulders, compressed, futura, helvetica, Lines, nintendo, .tracking (+2 more)

### Community 47 - "CaseIterable"
Cohesion: 0.12
Nodes (16): GameDifficulty, custom, easy, hard, normal, veryHard, ProfileSection, .icon (+8 more)

### Community 50 - "CodingKeys"
Cohesion: 0.11
Nodes (19): CodingKeys, backgroundImage, backgroundImageAdditional, descriptionRaw, developers, esrbRating, genres, id (+11 more)

### Community 51 - "ShelfViews.swift"
Cohesion: 0.13
Nodes (26): CaseCap, CaseCastShadow, .body, CaseContactShadow, .body, CaseFilm, .body, CaseInsert (+18 more)

### Community 52 - ".body"
Cohesion: 0.18
Nodes (10): APIKeyWarningView, .body, BacklogSuggestion, DiscoverView, .body, EndcapFeature, StoreShelf, .body (+2 more)

### Community 53 - "StatisticsView.swift"
Cohesion: 0.07
Nodes (39): Charts, AdditionalStatsView, .body, .completionRate, ChartContainer, .body, .chartTitle, ChartTypeButton (+31 more)

### Community 54 - "SwiftUI"
Cohesion: 0.14
Nodes (10): AboutView, .body, AppIconPickerView, .body, DataInfoRow, .body, SettingsRow, .body (+2 more)

### Community 55 - "SteamService.swift"
Cohesion: 0.05
Nodes (38): SteamAchievement, SteamAchievementInfo, SteamConfig, .isConfigured, SteamGame, .coverURL, .headerURL, .lastPlayedDate (+30 more)

### Community 56 - "GameDetailView"
Cohesion: 0.13
Nodes (14): PressableCardStyle, FaceOutCase, .body, .body, .shelf, .body, GameDetailView, .hasUnsavedChanges (+6 more)

### Community 57 - "CurrentGameWidgetView"
Cohesion: 0.33
Nodes (4): CurrentGameWidgetView, .body, .emptyView, formatPlayTime()

### Community 58 - "StickerView"
Cohesion: 0.15
Nodes (9): CopiedBadge, .body, copyPNG(), HoloSheen, LockedStickerSlot, .body, StickerView, .art (+1 more)

### Community 59 - "CodingKeys"
Cohesion: 0.12
Nodes (17): CodingKeys, completedAt, completion, coverURL, gameId, genres, isFavorite, isSpoiler (+9 more)

### Community 60 - "AboutSection"
Cohesion: 0.24
Nodes (8): AboutSection, .body, .dash, .developer, .release, ExpandableText, .body, .isTruncated

### Community 61 - "BackupContent"
Cohesion: 0.27
Nodes (3): CryptoKit, BackupContent, OnlineBackupTests

### Community 62 - "lib.js"
Cohesion: 0.23
Nodes (13): baseURL(), callbackURL(), env(), igdb(), igdbToken(), LIBRARY_FIELDS, makeState(), query() (+5 more)

### Community 63 - "Sticker"
Cohesion: 0.14
Nodes (12): Sticker, .hasArt, .isHolo, .isOutOfArt, Reason, completed, .isPlaytime, .label (+4 more)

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
Cohesion: 0.07
Nodes (7): Gameboxd, RemoteImage, AppLocaleTests, BackendDecodingTests, RemoteImageTests, StarsTests, XCTest

### Community 68 - "AchievementCategory"
Cohesion: 0.14
Nodes (13): AchievementCategory, collection, completion, dedication, exploration, .icon, social, time (+5 more)

### Community 69 - "PlayStationService.swift"
Cohesion: 0.20
Nodes (12): PSNGameListResponse, PSNPlayedTitle, Concept, PSNPlayedTitlesResponse, PSNTrophyCounts, .total, PSNTrophyListResponse, Trophy (+4 more)

### Community 70 - "PlatformBand"
Cohesion: 0.22
Nodes (8): .capHeight, .caseHeight, .spineCorner, .spineWidth, FrontPrint, .body, PlatformBand, .body

### Community 71 - "GamingPlatform"
Cohesion: 0.15
Nodes (13): GamingPlatform, .accentColor, .color, .description, .icon, .id, playstation, .setupInstructions (+5 more)

### Community 75 - "makeIsolatedStore"
Cohesion: 0.23
Nodes (4): ImportedGame, .completionPercentage, makeIsolatedStore(), PSNLibraryTests

### Community 76 - "MoodTag"
Cohesion: 0.15
Nodes (13): MoodTag, addictive, beautiful, challenging, .color, emotional, fun, .icon (+5 more)

### Community 78 - "OnlineBackup"
Cohesion: 0.24
Nodes (4): OnlineBackup, .isOn, Record, State

### Community 79 - "SecurityManager"
Cohesion: 0.13
Nodes (9): SecurityManager, SecurityManagerTests, Credits, Gameboxd, Getting started, Project status, Project structure, Under the hood (+1 more)

### Community 81 - "GameDetailHeader"
Cohesion: 0.15
Nodes (12): AddToListSheet, .body, GameDetailHeader, .body, .ratingLabel, .subtitle, PlatformPicker, .band (+4 more)

### Community 84 - ".body"
Cohesion: 0.29
Nodes (4): PlayDetailsSection, .body, .body, ShotIndex

### Community 85 - "SharedDataProvider"
Cohesion: 0.23
Nodes (5): SharedDataProvider, Keys, Snapshot, WidgetGame, WidgetKit

### Community 87 - ".stickers"
Cohesion: 0.31
Nodes (5): albumEntries(), StickerAlbumSection, .body, StickerAlbumView, .body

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
Cohesion: 0.24
Nodes (3): PSNLibrary, PSNUserProfileResponse, Avatar

### Community 96 - "ChartType"
Cohesion: 0.33
Nodes (6): ChartType, byGenre, byPlatform, byRating, byStatus, gamesPerMonth

### Community 97 - "NotificationsSettingsView"
Cohesion: 0.33
Nodes (4): NotificationsSettingsView, .body, .notificationStatusColor, .notificationStatusText

### Community 98 - "StarRow"
Cohesion: 0.07
Nodes (26): CompactGameCard, .body, GameCard, .body, StarRating, .body, .shown, .step (+18 more)

### Community 101 - "GameStatus"
Cohesion: 0.18
Nodes (9): GameStatus, .color, completed, .icon, none, platinum, playing, shelved (+1 more)

### Community 103 - "Section"
Cohesion: 0.18
Nodes (10): GameSpine, Shelf, ShelfLibrary, .body, Section, .sections, ShelfLight, .body (+2 more)

### Community 106 - "AccountError"
Cohesion: 0.22
Nodes (8): AccountError, confirmEmail, .errorDescription, invalidUsername, message, noMailServer, notConfigured, usernameTaken

### Community 107 - "CodingKeys"
Cohesion: 0.25
Nodes (8): CodingKeys, avatarURL, bio, displayName, id, isPublic, steamId, username

### Community 108 - ".body"
Cohesion: 0.38
Nodes (3): MainTabView, .body, SessionAccessoryModifier

### Community 110 - "BackendConfig"
Cohesion: 0.40
Nodes (3): BackendConfig, .isConfigured, .url

### Community 111 - "iCloudSyncView"
Cohesion: 0.19
Nodes (9): iCloudSyncView, .body, SyncStatus, .color, error, .icon, idle, success (+1 more)

### Community 112 - "ZoomableImage"
Cohesion: 0.20
Nodes (7): ScreenshotStrip, .body, ScreenshotViewer, .body, SimilarGamesShelf, ZoomableImage, .body

### Community 114 - "CodingKey"
Cohesion: 0.33
Nodes (5): CodingKeys, displayName, username, CodingKeys, user

### Community 115 - "CodingKeys"
Cohesion: 0.50
Nodes (4): CodingKeys, accountId, earnedTrophies, trophyLevel

### Community 118 - "PlayStationService"
Cohesion: 0.26
Nodes (3): PlayStationService, TokenResponse, PSNProfileResponse

### Community 120 - "Barcode"
Cohesion: 0.67
Nodes (3): Barcode, .body, .smallPrint

### Community 122 - "StatPeriod"
Cohesion: 0.50
Nodes (4): StatPeriod, allTime, month, year

### Community 125 - "PlayStationServiceError"
Cohesion: 0.22
Nodes (9): PlayStationServiceError, decodingError, .errorDescription, invalidNPSSO, networkError, notSignedIn, rateLimited, signInFailed (+1 more)

### Community 127 - ".swiftlint.yml"
Cohesion: 0.40
Nodes (4): disabled_rules, excluded, included, opt_in_rules

### Community 131 - "HapticManager"
Cohesion: 0.29
Nodes (3): HapticManager, .body, UIKit

### Community 132 - "BacklogPickWidgetView"
Cohesion: 0.67
Nodes (3): BacklogPickWidgetView, .body, .emptyView

## Knowledge Gaps
- **481 isolated node(s):** `.body`, `.body`, `.body`, `.body`, `.body` (+476 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 801 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **35 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `GameStore` connect `GameStore` to `GoalType`, `ProfileView.swift`, `Game`, `UUID`, `GameList`, `UserProfile`, `GameboxdApp`, `GamingPlatform`, `Achievement`, `ImportedGame`, `.saveGames`, `LinkPlatformSheet`, `.load`, `FileStore`, `SwiftUI`, `SteamService.swift`, `BackupContent`, `Sticker`, `AchievementCategory`, `GamingPlatform`, `.saveGameLists`, `SwiftUI`, `Game`, `makeIsolatedStore`, `OnlineBackup`, `SteamSessionSuggestion`, `GameStoreTests`, `SharedDataProvider`, `.refreshPlayStationGames`, `.stickers`, `FileStoreTests`, `.merge`, `GameStatus`, `iCloudSyncView`, `ExportData`?**
  _High betweenness centrality (0.106) - this node is a cross-community bridge._
- **Are the 18 inferred relationships involving `GameStore` (e.g. with `.recentlyUnlocked` and `.unlockedCount`) actually correct?**
  _`GameStore` has 18 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.body`, `.body`, `.body` to the rest of the system?**
  _481 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `CachedAsyncImage` be split into smaller, more focused modules?**
  _Cohesion score 0.0639269406392694 - nodes in this community are weakly interconnected._
- **Why does `Game` connect `Game` to `CachedAsyncImage`, `.makeCase`, `GameStore`, `ShelfPosterLayout`, `UUID`, `.body`, `DiaryView.swift`, `View`, `OnboardingView`, `SleeveBack`, `GameList`, `GameShareCard`, `Codable`, `.saveGames`, `.earned`, `CaseIterable`, `StatisticsView.swift`, `GameDetailView`, `AboutSection`, `Gameboxd`, `Game`, `MoodTag`, `StickerService`, `SteamSessionSuggestion`, `.body`, `GameStatus`, `Section`, `.games`?**
  _High betweenness centrality (0.103) - this node is a cross-community bridge._
- **Are the 45 inferred relationships involving `Game` (e.g. with `.earned()` and `.push()`) actually correct?**
  _`Game` has 45 INFERRED edges - model-reasoned connections that need verification._
- **Should `.makeCase` be split into smaller, more focused modules?**
  _Cohesion score 0.0539906103286385 - nodes in this community are weakly interconnected._