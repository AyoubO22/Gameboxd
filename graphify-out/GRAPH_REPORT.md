# Graph Report - Gameboxd  (2026-12-24)

## Corpus Check
- 119 files · ~101,213 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 21 file(s) not represented in the graph (top: .ttf 5, .plist 3, (none) 2)

## Summary
- 2567 nodes · 5929 edges · 137 communities (101 shown, 36 thin omitted)
- Extraction: 90% EXTRACTED · 10% INFERRED · 0% AMBIGUOUS · INFERRED: 594 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `c1200cef`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- CachedAsyncImage
- CaseSolid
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
- UUID
- SteamSessionSuggestion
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
- .body
- GameboxdApp
- GamingPlatform
- StickerMaker
- Codable
- AccountService
- LibraryView
- AuthView
- ImportedGame
- RAWGService
- .saveGames
- Decodable
- RemoteActivity
- .earned
- CodingKeys
- SpineFont
- CaseIterable
- .url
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
- SpineArt
- .body
- lib.js
- Sticker
- ComparisonSubRatingRow
- screenshots
- Context
- Gameboxd
- Achievement
- PlayStationService.swift
- PlatformBand
- GamingPlatform
- .makeCase
- SwiftUI
- PEGIBadge
- makeIsolatedStore
- MoodTag
- GameBox3DView.swift
- OnlineBackup
- SecurityManager
- StickerService
- GameDetailHeader
- SteamAchievementsSection
- GameStoreTests
- TiltMotion
- SharedDataProvider
- RecommendationsView
- .stickers
- FileStoreTests
- .merge
- CodingKeys
- ShelfTip
- BacklogPickWidget
- StudioMark
- Kind
- String
- ProfileSection
- NotificationsSettingsView
- StarRow
- XCTestCase
- GameStatus
- SteamServiceError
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
- Decodable
- StudioBackdrop
- LinkPlatformSheet
- PlayStationService
- Barcode
- .init
- Font.TextStyle
- 4_half_stars.js
- PlayStationServiceError
- PlaySessionAttributes
- .swiftlint.yml
- .body
- HapticManager
- BacklogPickWidgetView
- CLAUDE.md
- start.sh
- .games
- PlayStationConfig

## God Nodes (most connected - your core abstractions)
1. `GameStore` - 179 edges
2. `Game` - 68 edges
3. `GameStatus` - 40 edges
4. `CachedAsyncImage` - 39 edges
5. `PlaySession` - 38 edges
6. `PlatformBand` - 35 edges
7. `ImportedGame` - 33 edges
8. `GameList` - 32 edges
9. `RemoteLibraryGame` - 31 edges
10. `UserProfile` - 29 edges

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

## Communities (137 total, 36 thin omitted)

### Community 0 - "CachedAsyncImage"
Cohesion: 0.09
Nodes (12): CoreImage, CoreImage.CIFilterBuiltins, CachedAsyncImage, .body, ImageCache, UIColor, Color, metacriticColor() (+4 more)

### Community 1 - "CaseSolid"
Cohesion: 0.17
Nodes (8): CaseMesh, ProfileStep, Stop, CaseSolid, .insertHeight, .panel, .spineRun, RealityKit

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
Nodes (15): FlowLayout, FlowResult, SearchEmptyStateView, .body, SearchResultRow, .body, SearchView, .isPending (+7 more)

### Community 6 - "Backend"
Cohesion: 0.10
Nodes (9): Backend, ErrorAnswer, Field, Page, .token, BackendError, .errorDescription, TokenStore (+1 more)

### Community 8 - "ProfileView.swift"
Cohesion: 0.06
Nodes (39): .preview, GameStore, .accountPhotoURL, GoalNotches, .body, ListDetailViewFromProfile, .gamesInList, ListPreviewCard (+31 more)

### Community 9 - "ShelfViews.swift"
Cohesion: 0.17
Nodes (9): BlankFront, .body, SpineFace, .body, Ground, black, nintendoRed, solid (+1 more)

### Community 10 - "steps"
Cohesion: 0.07
Nodes (35): name, runs-on, steps, concurrency, cancel-in-progress, group, jobs, build-and-test (+27 more)

### Community 11 - "Game"
Cohesion: 0.10
Nodes (24): formatDuration(), Game, .artURL, .coverColor, .daysSinceStarted, .formattedPlayTime, .pegi, PlaySession (+16 more)

### Community 12 - ".body"
Cohesion: 0.09
Nodes (27): AboutSection, .body, .dash, .developer, .release, DetailSectionTitle, .body, ExpandableText (+19 more)

### Community 13 - "UUID"
Cohesion: 0.09
Nodes (9): UUID, .serverId, LibrarySync, LibraryChange, RemoteLibraryGame, .asGame, .gameStatus, .id (+1 more)

### Community 14 - "SteamSessionSuggestion"
Cohesion: 0.15
Nodes (6): SteamSessionSuggestion, SteamSync, SteamSyncRules, Plan, .unverifiedSteamId, SteamSyncTests

### Community 15 - "IGDBService"
Cohesion: 0.14
Nodes (8): IGDBService, Character, Game, .isConfigured, SearchResult, Cover, StickerArt, IGDBServiceTests

### Community 16 - "SocialService"
Cohesion: 0.12
Nodes (12): .query, SocialService, .hasLegacyPrivateChoice, .isSharing, .myId, SteamLinkResponse, SocialView, .body (+4 more)

### Community 17 - "DiaryView.swift"
Cohesion: 0.07
Nodes (33): AddPlaySessionView, .body, .canSave, .gameHeader, CalendarDayCell, .body, .dayNumber, CustomCalendarView (+25 more)

### Community 18 - "View"
Cohesion: 0.13
Nodes (22): ComparisonCard, .body, ComparisonCover, ComparisonSubRatingRow, .leftIsWinner, .rightIsWinner, ComparisonValueCell, .body (+14 more)

### Community 19 - "OnboardingView"
Cohesion: 0.11
Nodes (24): BigButton, .body, CaseFan, .body, Hint, .body, OnboardingView, .choices (+16 more)

### Community 20 - "SocialView"
Cohesion: 0.10
Nodes (24): ActivityRow, .body, .sentenceVerb, .verb, .who, FollowButton, NowPlayingStrip, .body (+16 more)

### Community 21 - "SleeveBack"
Cohesion: 0.15
Nodes (16): BackFeature, CaseSleeve, .body, PlaySticker, .body, .shows, SleeveBack, .backdrop (+8 more)

### Community 22 - "GameList"
Cohesion: 0.16
Nodes (14): GameList, .color, AddGameToListView, .availableGames, CreateListView, .body, .isEditing, ListDetailView (+6 more)

### Community 23 - "PlatformBand.Kind"
Cohesion: 0.12
Nodes (14): CaseFront, .insert, .panel, CaseOptics, CasePlastic, CaseSpec, PlatformBand.Kind, .isDVD (+6 more)

### Community 24 - "CGFloat"
Cohesion: 0.21
Nodes (11): CaseHeader, .body, PrintGrain, SpineHeader, .body, SpineTitle, SwitchMark, .body (+3 more)

### Community 25 - "env"
Cohesion: 0.07
Nodes (26): description, required, env, ARCHIVE_PATH, EXPORT_PATH, KEYCHAIN, KEYCHAIN_PASSWORD, PROJECT (+18 more)

### Community 26 - "PlaySessionLiveActivity.swift"
Cohesion: 0.11
Nodes (12): ActivityKit, AppIntents, PlaySessionAttributes, PlaySessionControl, TogglePlaySessionIntent, LockScreenView, .body, PauseButton (+4 more)

### Community 27 - "UserProfile"
Cohesion: 0.19
Nodes (8): EditProfileView, .body, .trimmedName, GameArtPicker, .body, PlatformChip, .body, .platformIcon

### Community 28 - "Typography"
Cohesion: 0.20
Nodes (16): Typography, .body, .bodyLarge, .bodyMedium, .caption, .captionMedium, .glyph, .headline (+8 more)

### Community 29 - "EmptyState"
Cohesion: 0.14
Nodes (20): CoreText, CardStyle, EmptyState, .body, MetricCard, .body, PillSegmentedControl, .body (+12 more)

### Community 32 - "GamingPlatform"
Cohesion: 0.20
Nodes (8): LinkedAccount, PlatformSyncResult, .isSuccess, .summary, LinkedAccountsView, .body, .connectedAccountsSection, .headerSection

### Community 33 - "StickerMaker"
Cohesion: 0.19
Nodes (3): StickerMaker, Cutout, Print

### Community 34 - "Codable"
Cohesion: 0.28
Nodes (16): Combine, RAWGConfig, .apiKey, RAWGDeveloper, RAWGEsrbRating, RAWGGame, RAWGGameDetail, RAWGGameResponse (+8 more)

### Community 35 - "AccountService"
Cohesion: 0.23
Nodes (6): AccountService, AuthAnswer, Availability, .isSignedIn, MailStatus, RemoteProfile

### Community 36 - "LibraryView"
Cohesion: 0.06
Nodes (36): AdvancedFiltersSheet, .body, EmptyStateView, .body, .emptyMessage, FilterButton, .body, FilterChip (+28 more)

### Community 37 - "AuthView"
Cohesion: 0.12
Nodes (16): AuthSecureField, .body, AuthTextField, .body, AuthView, AlertContent, .body, .isFormValid (+8 more)

### Community 38 - "ImportedGame"
Cohesion: 0.16
Nodes (13): AuthenticationServices, AddAllImportedButton, .body, AllImportedGamesView, .body, .filteredGames, ConnectedAccountCard, .body (+5 more)

### Community 39 - "RAWGService"
Cohesion: 0.16
Nodes (7): Shelf, newReleases, topRated, trending, upcoming, RAWGService, .hasValidAPIKey

### Community 41 - "Decodable"
Cohesion: 0.26
Nodes (5): IGDBCatalog, Entry, Company, Cover, Named

### Community 42 - "RemoteActivity"
Cohesion: 0.17
Nodes (12): Follow, NewActivity, NewFollow, RemoteActivity, Kind, added, completed, platinum (+4 more)

### Community 44 - "CodingKeys"
Cohesion: 0.10
Nodes (20): CodingKeys, backgroundImage, description, descriptionRaw, developers, esrbRating, genres, id (+12 more)

### Community 46 - "SpineFont"
Cohesion: 0.18
Nodes (9): SpineFont, bigShoulders, compressed, futura, helvetica, Lines, nintendo, .tracking (+1 more)

### Community 47 - "CaseIterable"
Cohesion: 0.11
Nodes (17): BacklogPriority, .color, high, .icon, low, medium, .sortOrder, urgent (+9 more)

### Community 50 - "CodingKeys"
Cohesion: 0.11
Nodes (19): CodingKeys, backgroundImage, backgroundImageAdditional, descriptionRaw, developers, esrbRating, genres, id (+11 more)

### Community 51 - "ShelfViews.swift"
Cohesion: 0.14
Nodes (24): CaseCap, CaseCastShadow, .body, CaseContactShadow, .body, CaseFilm, .body, CaseInsert (+16 more)

### Community 52 - ".body"
Cohesion: 0.18
Nodes (10): APIKeyWarningView, .body, BacklogSuggestion, DiscoverView, .body, EndcapFeature, StoreShelf, .body (+2 more)

### Community 53 - "StatisticsView.swift"
Cohesion: 0.06
Nodes (49): Charts, AdditionalStatsView, .body, .completionRate, ChartContainer, .body, .chartTitle, ChartTypeButton (+41 more)

### Community 54 - "SwiftUI"
Cohesion: 0.21
Nodes (8): AboutView, .body, AppIconPickerView, .body, DataInfoRow, .body, SettingsRow, .body

### Community 55 - "SteamService.swift"
Cohesion: 0.13
Nodes (21): SteamAchievement, SteamAchievementInfo, SteamConfig, .isConfigured, SteamGame, .coverURL, .headerURL, .lastPlayedDate (+13 more)

### Community 56 - "GameDetailView"
Cohesion: 0.13
Nodes (15): PressableCardStyle, CompactGameCard, .body, GameCard, FaceOutCase, .body, .shelf, .body (+7 more)

### Community 57 - "CurrentGameWidgetView"
Cohesion: 0.33
Nodes (4): CurrentGameWidgetView, .body, .emptyView, formatPlayTime()

### Community 58 - "StickerView"
Cohesion: 0.15
Nodes (9): CopiedBadge, .body, copyPNG(), HoloSheen, LockedStickerSlot, .body, StickerView, .art (+1 more)

### Community 59 - "CodingKeys"
Cohesion: 0.12
Nodes (17): CodingKeys, completedAt, completion, coverURL, gameId, genres, isFavorite, isSpoiler (+9 more)

### Community 60 - "SpineArt"
Cohesion: 0.22
Nodes (5): SleeveGeometry, SpineArt, .cost, SpineCut, SpineCutter

### Community 62 - "lib.js"
Cohesion: 0.23
Nodes (13): baseURL(), callbackURL(), env(), igdb(), igdbToken(), LIBRARY_FIELDS, makeState(), query() (+5 more)

### Community 63 - "Sticker"
Cohesion: 0.14
Nodes (12): Sticker, .hasArt, .isHolo, .isOutOfArt, Reason, completed, .isPlaytime, .label (+4 more)

### Community 64 - "ComparisonSubRatingRow"
Cohesion: 0.20
Nodes (8): .body, PickerSide, .id, left, right, RatingBar, .body, .fraction

### Community 65 - "screenshots"
Cohesion: 0.09
Nodes (22): RAWG_API_KEY, jobs, screenshots, name, on, pull_request, workflow_dispatch, contents (+14 more)

### Community 66 - "Context"
Cohesion: 0.20
Nodes (7): BacklogPickEntry, BacklogPickProvider, CurrentGameEntry, CurrentGameProvider, YearlyGoalEntry, .progress, YearlyGoalProvider

### Community 68 - "Achievement"
Cohesion: 0.06
Nodes (40): AchievementToast, .body, ContentView, .body, Achievement, .progressPercentage, AchievementCategory, collection (+32 more)

### Community 69 - "PlayStationService.swift"
Cohesion: 0.22
Nodes (12): PSNGameListResponse, PSNGameTitle, PSNPlayedTitle, Concept, PSNPlayedTitlesResponse, PSNProfileResponse, PSNTrophyCounts, .total (+4 more)

### Community 70 - "PlatformBand"
Cohesion: 0.20
Nodes (6): .capHeight, .caseHeight, .spineCorner, .spineWidth, .body, PlatformBand

### Community 71 - "GamingPlatform"
Cohesion: 0.15
Nodes (13): GamingPlatform, .accentColor, .color, .description, .icon, .id, playstation, .setupInstructions (+5 more)

### Community 74 - "PEGIBadge"
Cohesion: 0.22
Nodes (6): FrontPrint, PEGIBadge, .body, .color, .body, .body

### Community 75 - "makeIsolatedStore"
Cohesion: 0.18
Nodes (4): ImportedGame, .completionPercentage, makeIsolatedStore(), PSNLibraryTests

### Community 76 - "MoodTag"
Cohesion: 0.15
Nodes (13): MoodTag, addictive, beautiful, challenging, .color, emotional, fun, .icon (+5 more)

### Community 77 - "GameBox3DView.swift"
Cohesion: 0.19
Nodes (9): ContactShadow, .body, GameBox3DView, SeamStrip, .body, UIColor, .isLight, .relativeLuminance (+1 more)

### Community 78 - "OnlineBackup"
Cohesion: 0.13
Nodes (7): CryptoKit, BackupContent, OnlineBackup, .isOn, Record, State, OnlineBackupTests

### Community 79 - "SecurityManager"
Cohesion: 0.13
Nodes (9): SecurityManager, SecurityManagerTests, Credits, Gameboxd, Getting started, Project status, Project structure, Under the hood (+1 more)

### Community 81 - "GameDetailHeader"
Cohesion: 0.13
Nodes (12): AddToListSheet, .body, GameDetailHeader, .ratingLabel, .subtitle, ShotIndex, PlatformPicker, .band (+4 more)

### Community 82 - "SteamAchievementsSection"
Cohesion: 0.21
Nodes (4): SteamAchievementsSection, .body, SteamSuggestionsBanner, .body

### Community 84 - "TiltMotion"
Cohesion: 0.28
Nodes (5): CoreMotion, TiltMotion, .body, .body, Observation

### Community 85 - "SharedDataProvider"
Cohesion: 0.23
Nodes (5): SharedDataProvider, Keys, Snapshot, WidgetGame, WidgetKit

### Community 86 - "RecommendationsView"
Cohesion: 0.21
Nodes (10): LoadingRecommendationsView, .body, RecommendationGameCard, .body, .isInLibrary, RecommendationSection, RecommendationSectionView, .body (+2 more)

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
Cohesion: 0.15
Nodes (7): PSNLibrary, CodingKeys, accountId, earnedTrophies, trophyLevel, PSNUserProfileResponse, Avatar

### Community 96 - "ProfileSection"
Cohesion: 0.29
Nodes (7): ProfileSection, .icon, .id, lists, stickers, .title, year

### Community 97 - "NotificationsSettingsView"
Cohesion: 0.33
Nodes (4): NotificationsSettingsView, .body, .notificationStatusColor, .notificationStatusText

### Community 98 - "StarRow"
Cohesion: 0.06
Nodes (23): .body, StarRating, .body, .shown, .step, StarRow, .body, Stars (+15 more)

### Community 101 - "GameStatus"
Cohesion: 0.18
Nodes (9): GameStatus, .color, completed, .icon, none, platinum, playing, shelved (+1 more)

### Community 102 - "SteamServiceError"
Cohesion: 0.22
Nodes (9): SteamServiceError, decodingError, .errorDescription, invalidSteamId, networkError, noGamesFound, notConfigured, profilePrivate (+1 more)

### Community 103 - "Section"
Cohesion: 0.18
Nodes (11): GameSpine, ShelfLabel, .body, ShelfLibrary, .body, Section, .sections, ShelfLight (+3 more)

### Community 106 - "AccountError"
Cohesion: 0.17
Nodes (9): AccountError, confirmEmail, .errorDescription, invalidUsername, message, noMailServer, notConfigured, usernameTaken (+1 more)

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
Cohesion: 0.36
Nodes (4): ScreenshotViewer, .body, ZoomableImage, .body

### Community 114 - "CodingKey"
Cohesion: 0.33
Nodes (5): CodingKeys, displayName, username, CodingKeys, user

### Community 115 - "Decodable"
Cohesion: 0.50
Nodes (4): Empty, TokenResponse, PSNTrophyListResponse, Trophy

### Community 117 - "LinkPlatformSheet"
Cohesion: 0.60
Nodes (3): LinkPlatformSheet, .body, .playStationSignIn

### Community 120 - "Barcode"
Cohesion: 0.67
Nodes (3): Barcode, .body, .smallPrint

### Community 125 - "PlayStationServiceError"
Cohesion: 0.20
Nodes (9): PlayStationServiceError, decodingError, .errorDescription, invalidNPSSO, networkError, notSignedIn, rateLimited, signInFailed (+1 more)

### Community 127 - ".swiftlint.yml"
Cohesion: 0.40
Nodes (4): disabled_rules, excluded, included, opt_in_rules

### Community 130 - ".body"
Cohesion: 0.25
Nodes (5): DS, Colors, Radius, Spacing, .body

### Community 131 - "HapticManager"
Cohesion: 0.29
Nodes (3): HapticManager, .body, UIKit

### Community 132 - "BacklogPickWidgetView"
Cohesion: 0.67
Nodes (3): BacklogPickWidgetView, .body, .emptyView

## Knowledge Gaps
- **480 isolated node(s):** `none`, `wantToPlay`, `playing`, `completed`, `shelved` (+475 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 795 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **36 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `GameStore` connect `GameStore` to `GoalType`, `.distinct`, `ProfileView.swift`, `Game`, `UUID`, `SteamSessionSuggestion`, `GameList`, `.body`, `GameboxdApp`, `GamingPlatform`, `ImportedGame`, `.saveGames`, `.refreshPlayStationGames`, `FileStore`, `Sticker`, `Achievement`, `GamingPlatform`, `SwiftUI`, `makeIsolatedStore`, `OnlineBackup`, `SteamAchievementsSection`, `GameStoreTests`, `SharedDataProvider`, `.stickers`, `FileStoreTests`, `.merge`, `GameStatus`, `iCloudSyncView`, `ExportData`?**
  _High betweenness centrality (0.139) - this node is a cross-community bridge._
- **Are the 19 inferred relationships involving `GameStore` (e.g. with `.body` and `.recentlyUnlocked`) actually correct?**
  _`GameStore` has 19 INFERRED edges - model-reasoned connections that need verification._
- **What connects `none`, `wantToPlay`, `playing` to the rest of the system?**
  _480 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `CachedAsyncImage` be split into smaller, more focused modules?**
  _Cohesion score 0.09142857142857143 - nodes in this community are weakly interconnected._
- **Why does `Game` connect `Game` to `GameStore`, `UsernameSetupView`, `.distinct`, `.body`, `UUID`, `DiaryView.swift`, `OnboardingView`, `SleeveBack`, `GameList`, `Codable`, `LibraryView`, `.saveGames`, `.earned`, `CaseIterable`, `StatisticsView.swift`, `GameDetailView`, `.makeCase`, `MoodTag`, `StickerService`, `StarRow`, `GameStatus`, `Section`, `.body`?**
  _High betweenness centrality (0.094) - this node is a cross-community bridge._
- **Are the 44 inferred relationships involving `Game` (e.g. with `.earned()` and `.push()`) actually correct?**
  _`Game` has 44 INFERRED edges - model-reasoned connections that need verification._
- **Should `GameStore` be split into smaller, more focused modules?**
  _Cohesion score 0.07474747474747474 - nodes in this community are weakly interconnected._