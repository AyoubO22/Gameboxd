# Graph Report - Gameboxd  (2026-12-24)

## Corpus Check
- 124 files · ~104,003 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 22 file(s) not represented in the graph (top: .ttf 5, .plist 3, .xcstrings 3)

## Summary
- 2621 nodes · 6147 edges · 138 communities (105 shown, 33 thin omitted)
- Extraction: 89% EXTRACTED · 11% INFERRED · 0% AMBIGUOUS · INFERRED: 684 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `ede81f01`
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
- RemoteLibraryGame
- LibraryView
- IGDBService
- SocialService
- DiaryView.swift
- View
- OnboardingView
- SocialView
- SleeveBack
- GameList
- CaseFront
- BacklogPriority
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
- CaseSolid
- AuthView
- RAWGService
- Codable
- Decodable
- String
- .earned
- CodingKeys
- .body
- YearlyGoalEntry
- CaseIterable
- ImportedGame
- FileStore
- StatisticsView.swift
- PlankTop
- .body
- GamesPerMonthChart
- SwiftUI
- Plan
- .body
- SteamService.swift
- StickerView
- RecommendationsView
- SharedDataProvider
- AchievementCategory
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
- .addPlaySession
- SwiftUI
- Game
- makeIsolatedStore
- MoodTag
- ListDetailViewFromProfile
- Foundation
- SteamAchievementsSection
- StickerService
- GameDetailHeader
- AccountError
- GameStoreTests
- PlatformChart
- LinkPlatformSheet
- .stickers
- FileStoreTests
- .saveGameLists
- CodingKeys
- TiltMotion
- PSNGameTitle
- ShelfPosterView
- Kind
- String
- ChartType
- NotificationsSettingsView
- StarRow
- String
- GameStatus
- GameboxdApp
- ShelfViews.swift
- PSNTokenStore
- BackupContent
- Kind
- CodingKeys
- .body
- DiscoverCache
- BackendDecodingTests
- iCloudSyncView
- YearInReviewView
- ShareSheet
- StudioBackdrop
- CodingKeys
- BacklogPickWidgetView
- .score
- PlayStationService
- Barcode
- .init
- StatPeriod
- 4_half_stars.js
- PlayStationServiceError
- PlaySessionAttributes
- .swiftlint.yml
- AppInfo.swift
- AdditionalStatsView
- SteamServiceError
- CLAUDE.md
- start.sh
- .distinct
- BackendConfig
- .signIn

## God Nodes (most connected - your core abstractions)
1. `GameStore` - 200 edges
2. `Game` - 70 edges
3. `GameStatus` - 43 edges
4. `PlatformBand` - 41 edges
5. `CachedAsyncImage` - 39 edges
6. `PlaySession` - 38 edges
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

## Communities (138 total, 33 thin omitted)

### Community 0 - "CachedAsyncImage"
Cohesion: 0.07
Nodes (17): CoreImage, CoreImage.CIFilterBuiltins, CachedAsyncImage, ImageCache, UIColor, Color, metacriticColor(), SleeveGeometry (+9 more)

### Community 1 - ".makeCase"
Cohesion: 0.14
Nodes (12): CasePlastic, ContactShadow, .body, GameBox3DView, GameBoxFactory, SeamStrip, .body, UIColor (+4 more)

### Community 2 - "GameStore"
Cohesion: 0.09
Nodes (16): .lockedAchievements, .unlockedAchievements, GameStore, .achievementAlerts, StorageKeys, .averageRating, .backlog, .completedThisYear (+8 more)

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
Cohesion: 0.13
Nodes (9): Backend, ErrorAnswer, Field, Page, .token, BackendError, .errorDescription, TokenStore (+1 more)

### Community 7 - "ShelfPosterLayout"
Cohesion: 0.16
Nodes (6): ShelfPoster, .body, ShelfPosterLayout, Row, .games, ShelfPosterTests

### Community 8 - "ProfileView.swift"
Cohesion: 0.10
Nodes (23): .preview, MyListsSection, ProfileAvatar, .body, .emoji, .gameArt, ProfileBanner, .body (+15 more)

### Community 9 - "SpineFace"
Cohesion: 0.14
Nodes (13): BlankFront, .body, .body, .body, SpineFace, Ground, black, nintendoRed (+5 more)

### Community 10 - "steps"
Cohesion: 0.06
Nodes (37): name, runs-on, steps, concurrency, cancel-in-progress, group, jobs, build-and-test (+29 more)

### Community 11 - "Game"
Cohesion: 0.14
Nodes (19): formatDuration(), Game, .artURL, .coverColor, .daysSinceStarted, .formattedPlayTime, .pegi, PlaySession (+11 more)

### Community 12 - "GameDetailSections.swift"
Cohesion: 0.08
Nodes (29): AboutSection, .body, .dash, .developer, .release, DetailSectionTitle, .body, ExpandableText (+21 more)

### Community 13 - "RemoteLibraryGame"
Cohesion: 0.05
Nodes (24): LibrarySync, LibraryChange, RemoteLibraryGame, .asGame, CodingKeys, completedAt, completion, coverURL (+16 more)

### Community 14 - "LibraryView"
Cohesion: 0.05
Nodes (44): EnvironmentValues, ShelfTip, .image, .message, .title, SpinCaseTip, .image, .message (+36 more)

### Community 15 - "IGDBService"
Cohesion: 0.14
Nodes (8): IGDBService, Character, Game, .isConfigured, SearchResult, Cover, StickerArt, IGDBServiceTests

### Community 16 - "SocialService"
Cohesion: 0.12
Nodes (12): SocialService, .hasLegacyPrivateChoice, .myId, SteamLinkResponse, .body, .body, .body, SocialView (+4 more)

### Community 17 - "DiaryView.swift"
Cohesion: 0.07
Nodes (32): AddPlaySessionView, .body, .canSave, .gameHeader, CalendarDayCell, .body, .dayNumber, CustomCalendarView (+24 more)

### Community 18 - "View"
Cohesion: 0.15
Nodes (19): ComparisonCard, ComparisonCover, ComparisonValueCell, .body, GameComparisonView, .body, .bothSelected, .comparisonDivider (+11 more)

### Community 19 - "OnboardingView"
Cohesion: 0.11
Nodes (24): BigButton, .body, CaseFan, .body, Hint, .body, OnboardingView, .choices (+16 more)

### Community 20 - "SocialView"
Cohesion: 0.12
Nodes (18): AuthenticationServices, ActivityRow, .body, .sentenceVerb, .verb, .who, FollowButton, NowPlayingStrip (+10 more)

### Community 21 - "SleeveBack"
Cohesion: 0.15
Nodes (16): BackFeature, CaseSleeve, .body, PlaySticker, .body, .shows, SleeveBack, .backdrop (+8 more)

### Community 22 - "GameList"
Cohesion: 0.14
Nodes (16): GameList, .color, AddGameToListView, .availableGames, .body, CreateListView, .body, .isEditing (+8 more)

### Community 23 - "CaseFront"
Cohesion: 0.13
Nodes (12): CaseFront, .insert, .panel, CaseOptics, CaseSpec, PlatformBand.Kind, .isDVD, .isSwitch (+4 more)

### Community 24 - "BacklogPriority"
Cohesion: 0.07
Nodes (28): BacklogPriority, .color, high, .icon, .label, low, medium, .sortOrder (+20 more)

### Community 25 - "env"
Cohesion: 0.07
Nodes (26): description, required, env, ARCHIVE_PATH, EXPORT_PATH, KEYCHAIN, KEYCHAIN_PASSWORD, PROJECT (+18 more)

### Community 26 - "PlaySessionLiveActivity.swift"
Cohesion: 0.10
Nodes (13): ActivityKit, AppIntents, PlaySessionAttributes, PlaySessionControl, TogglePlaySessionIntent, LockScreenView, .body, PauseButton (+5 more)

### Community 27 - "UserProfile"
Cohesion: 0.13
Nodes (14): UserProfile, AvatarKind, emoji, game, photo, .themeColor, EditProfileView, .body (+6 more)

### Community 28 - "GameShareCard"
Cohesion: 0.27
Nodes (5): GameShareCard, .backgroundColor, .body, .textColor, ShareCardView

### Community 29 - "Typography"
Cohesion: 0.20
Nodes (16): Typography, .body, .bodyLarge, .bodyMedium, .caption, .captionMedium, .glyph, .headline (+8 more)

### Community 30 - "Achievement"
Cohesion: 0.10
Nodes (23): Achievement, .progressPercentage, AchievementCard, .body, .color, achievementColor(), AchievementDetailSheet, .body (+15 more)

### Community 32 - "GamingPlatform"
Cohesion: 0.10
Nodes (21): GamingPlatform, .accentColor, .color, .description, .icon, .id, playstation, .setupInstructions (+13 more)

### Community 33 - "StickerMaker"
Cohesion: 0.19
Nodes (3): StickerMaker, Cutout, Print

### Community 34 - "EmptyState"
Cohesion: 0.13
Nodes (20): CoreText, EmptyState, .body, Font.TextStyle, .uiKit, MetricCard, .body, PillSegmentedControl (+12 more)

### Community 35 - "AccountService"
Cohesion: 0.23
Nodes (6): AccountService, AuthAnswer, Availability, .isSignedIn, MailStatus, RemoteProfile

### Community 36 - "CaseSolid"
Cohesion: 0.16
Nodes (9): CaseMesh, ProfileStep, Stop, CaseSolid, .insertHeight, .panel, .spineRun, RealityKit (+1 more)

### Community 37 - "AuthView"
Cohesion: 0.11
Nodes (16): AuthSecureField, .body, AuthTextField, .body, AuthView, AlertContent, .body, .isFormValid (+8 more)

### Community 38 - "RAWGService"
Cohesion: 0.15
Nodes (7): Shelf, newReleases, topRated, trending, upcoming, RAWGService, .hasValidAPIKey

### Community 39 - "Codable"
Cohesion: 0.28
Nodes (16): Combine, RAWGConfig, .apiKey, RAWGDeveloper, RAWGEsrbRating, RAWGGame, RAWGGameDetail, RAWGGameResponse (+8 more)

### Community 41 - "Decodable"
Cohesion: 0.26
Nodes (6): Empty, IGDBCatalog, Entry, Company, Cover, Named

### Community 42 - "String"
Cohesion: 0.36
Nodes (4): Follow, NewActivity, NewFollow, RemoteActivity

### Community 44 - "CodingKeys"
Cohesion: 0.04
Nodes (44): CodingKeys, backgroundImage, description, descriptionRaw, developers, esrbRating, genres, id (+36 more)

### Community 45 - ".body"
Cohesion: 0.18
Nodes (10): APIKeyWarningView, .body, BacklogSuggestion, DiscoverView, .body, EndcapFeature, StoreShelf, .body (+2 more)

### Community 46 - "YearlyGoalEntry"
Cohesion: 0.20
Nodes (7): completion, BacklogPickEntry, BacklogPickProvider, CurrentGameProvider, YearlyGoalEntry, .progress, YearlyGoalProvider

### Community 47 - "CaseIterable"
Cohesion: 0.29
Nodes (7): ProfileSection, .icon, .id, lists, stickers, .title, year

### Community 48 - "ImportedGame"
Cohesion: 0.16
Nodes (13): ImportedGame, .completionPercentage, AddAllImportedButton, .body, AllImportedGamesView, .body, .filteredGames, ConnectedAccountCard (+5 more)

### Community 50 - "StatisticsView.swift"
Cohesion: 0.16
Nodes (16): Charts, ChartTypeButton, .body, GamingHabitsView, .body, .favoritePlatform, .mostPlayedGenre, HabitCard (+8 more)

### Community 51 - "PlankTop"
Cohesion: 0.40
Nodes (4): PlankTop, .body, ShelfPlank, .body

### Community 53 - "GamesPerMonthChart"
Cohesion: 0.16
Nodes (12): ChartContainer, .body, .chartTitle, GamesPerMonthChart, .body, .monthlyData, GenreChart, .body (+4 more)

### Community 54 - "SwiftUI"
Cohesion: 0.16
Nodes (10): AboutView, .body, AppIconPickerView, .body, DataInfoRow, .body, SettingsRow, .body (+2 more)

### Community 55 - "Plan"
Cohesion: 0.15
Nodes (5): SteamSessionSuggestion, SteamSync, SteamSyncRules, Plan, SteamSyncTests

### Community 56 - ".body"
Cohesion: 0.14
Nodes (6): AchievementToast, .body, ContentView, .body, HapticManager, .body

### Community 57 - "SteamService.swift"
Cohesion: 0.15
Nodes (17): SteamAchievement, SteamConfig, .isConfigured, SteamGame, .coverURL, .headerURL, .lastPlayedDate, SteamOwnedGames (+9 more)

### Community 58 - "StickerView"
Cohesion: 0.14
Nodes (10): CopiedBadge, .body, copyPNG(), HoloSheen, LockedStickerSlot, .body, StickerView, .art (+2 more)

### Community 59 - "RecommendationsView"
Cohesion: 0.21
Nodes (10): LoadingRecommendationsView, .body, RecommendationGameCard, .body, .isInLibrary, RecommendationSection, RecommendationSectionView, .body (+2 more)

### Community 60 - "SharedDataProvider"
Cohesion: 0.23
Nodes (5): SharedDataProvider, Keys, Snapshot, WidgetGame, WidgetKit

### Community 61 - "AchievementCategory"
Cohesion: 0.12
Nodes (13): AchievementCategory, collection, dedication, exploration, .icon, social, time, AchievementDefinition (+5 more)

### Community 62 - "lib.js"
Cohesion: 0.23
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
Cohesion: 0.14
Nodes (16): BacklogPickWidget, .body, CurrentGameEntry, CurrentGameWidget, .body, CurrentGameWidgetView, .body, .emptyView (+8 more)

### Community 68 - ".url"
Cohesion: 0.22
Nodes (7): RemoteImage, PlayerLibrarySection, .body, RemoteCover, .body, RemoteGameSheet, .body

### Community 69 - "PlayStationService.swift"
Cohesion: 0.20
Nodes (12): PSNGameListResponse, PSNPlayedTitle, Concept, PSNPlayedTitlesResponse, PSNTrophyCounts, .total, PSNTrophyListResponse, Trophy (+4 more)

### Community 70 - "Game"
Cohesion: 0.18
Nodes (4): .games, ShowcasePicker, .body, .candidates

### Community 71 - "CGFloat"
Cohesion: 0.07
Nodes (36): CaseHeader, .body, FrontPrint, PEGIBadge, .body, .color, PrintGrain, SpineFont (+28 more)

### Community 74 - "Game"
Cohesion: 0.15
Nodes (5): .body, .shelf, .body, .body, .signedOut

### Community 75 - "makeIsolatedStore"
Cohesion: 0.12
Nodes (4): AccountSpacesTests, makeIsolatedStore(), PSNLibraryTests, RemoteImageTests

### Community 76 - "MoodTag"
Cohesion: 0.15
Nodes (13): MoodTag, addictive, beautiful, challenging, .color, emotional, fun, .icon (+5 more)

### Community 77 - "ListDetailViewFromProfile"
Cohesion: 0.33
Nodes (6): ListDetailViewFromProfile, .body, .gamesInList, ListPreviewCard, .body, .body

### Community 78 - "Foundation"
Cohesion: 0.06
Nodes (16): CryptoKit, Foundation, OnlineBackup, .isOn, Record, State, SecurityManager, Locale (+8 more)

### Community 79 - "SteamAchievementsSection"
Cohesion: 0.22
Nodes (4): SteamAchievementInfo, SteamAchievementsSection, .body, SteamSuggestionsBanner

### Community 81 - "GameDetailHeader"
Cohesion: 0.12
Nodes (16): .body, AddToListSheet, .body, GameDetailHeader, .ratingLabel, .subtitle, GameDetailView, .body (+8 more)

### Community 82 - "AccountError"
Cohesion: 0.25
Nodes (8): AccountError, confirmEmail, .errorDescription, invalidUsername, message, noMailServer, notConfigured, usernameTaken

### Community 84 - "PlatformChart"
Cohesion: 0.47
Nodes (3): PlatformChart, .body, .platformData

### Community 85 - "LinkPlatformSheet"
Cohesion: 0.25
Nodes (3): LinkPlatformSheet, .body, .playStationSignIn

### Community 87 - ".stickers"
Cohesion: 0.30
Nodes (6): .body, albumEntries(), StickerAlbumSection, .body, StickerAlbumView, .body

### Community 89 - ".saveGameLists"
Cohesion: 0.13
Nodes (3): .body, CustomTagsView, .body

### Community 90 - "CodingKeys"
Cohesion: 0.18
Nodes (11): CodingKeys, createdAt, expand, gameCoverURL, gameTitle, id, kind, minutes (+3 more)

### Community 91 - "TiltMotion"
Cohesion: 0.28
Nodes (5): CoreMotion, TiltMotion, .body, .body, Observation

### Community 93 - "ShelfPosterView"
Cohesion: 0.32
Nodes (4): ShelfPosterView, .body, .facts, .title

### Community 94 - "Kind"
Cohesion: 0.12
Nodes (15): .capHeight, .caseHeight, .spineCorner, .spineWidth, PlatformBand, Kind, mac, mobile (+7 more)

### Community 95 - "String"
Cohesion: 0.31
Nodes (3): PSNLibrary, PSNUserProfileResponse, Avatar

### Community 96 - "ChartType"
Cohesion: 0.33
Nodes (6): ChartType, byGenre, byPlatform, byRating, byStatus, gamesPerMonth

### Community 97 - "NotificationsSettingsView"
Cohesion: 0.33
Nodes (4): NotificationsSettingsView, .body, .notificationStatusColor, .notificationStatusText

### Community 98 - "StarRow"
Cohesion: 0.10
Nodes (13): CompactGameCard, .body, GameCard, .body, StarRating, .body, .shown, .step (+5 more)

### Community 99 - "String"
Cohesion: 0.46
Nodes (3): SteamPlayerSummary, SteamRequest, SteamService

### Community 101 - "GameStatus"
Cohesion: 0.12
Nodes (13): GameStatus, .color, completed, .icon, none, platinum, playing, shelved (+5 more)

### Community 103 - "ShelfViews.swift"
Cohesion: 0.10
Nodes (30): CaseCap, CaseCastShadow, .body, CaseContactShadow, .body, CaseFilm, .body, CaseInsert (+22 more)

### Community 106 - "Kind"
Cohesion: 0.25
Nodes (8): Kind, added, completed, platinum, played, rated, reviewed, .verb

### Community 107 - "CodingKeys"
Cohesion: 0.25
Nodes (8): CodingKeys, avatarURL, bio, displayName, id, isPublic, steamId, username

### Community 111 - "iCloudSyncView"
Cohesion: 0.19
Nodes (9): iCloudSyncView, .body, SyncStatus, .color, error, .icon, idle, success (+1 more)

### Community 112 - "YearInReviewView"
Cohesion: 0.33
Nodes (6): GoalNotches, .body, YearInReviewView, .body, .years, .body

### Community 115 - "CodingKeys"
Cohesion: 0.50
Nodes (4): CodingKeys, accountId, earnedTrophies, trophyLevel

### Community 116 - "BacklogPickWidgetView"
Cohesion: 0.67
Nodes (3): BacklogPickWidgetView, .body, .emptyView

### Community 117 - ".score"
Cohesion: 0.29
Nodes (4): DS, Colors, Radius, Spacing

### Community 118 - "PlayStationService"
Cohesion: 0.22
Nodes (3): PlayStationService, TokenResponse, PSNProfileResponse

### Community 120 - "Barcode"
Cohesion: 0.67
Nodes (3): Barcode, .body, .smallPrint

### Community 122 - "StatPeriod"
Cohesion: 0.50
Nodes (4): StatPeriod, allTime, month, year

### Community 125 - "PlayStationServiceError"
Cohesion: 0.20
Nodes (9): PlayStationServiceError, decodingError, .errorDescription, invalidNPSSO, networkError, notSignedIn, rateLimited, signInFailed (+1 more)

### Community 127 - ".swiftlint.yml"
Cohesion: 0.40
Nodes (4): disabled_rules, excluded, included, opt_in_rules

### Community 129 - "AdditionalStatsView"
Cohesion: 0.24
Nodes (8): AdditionalStatsView, .body, .completionRate, RatingChart, .body, .ratingData, StatRow, .body

### Community 130 - "SteamServiceError"
Cohesion: 0.22
Nodes (9): SteamServiceError, decodingError, .errorDescription, invalidSteamId, networkError, noGamesFound, notConfigured, profilePrivate (+1 more)

### Community 144 - "BackendConfig"
Cohesion: 0.40
Nodes (3): BackendConfig, .isConfigured, .url

### Community 146 - ".signIn"
Cohesion: 0.17
Nodes (3): NoRedirects, PlayStationConfig, .signInURL

## Knowledge Gaps
- **464 isolated node(s):** `.progressPercentage`, `collection`, `time`, `exploration`, `social` (+459 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 793 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **33 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `GameStore` connect `GameStore` to `GoalType`, `ProfileView.swift`, `Game`, `RemoteLibraryGame`, `LibraryView`, `DiaryView.swift`, `GameList`, `UserProfile`, `Achievement`, `GameboxdApp`, `GamingPlatform`, `.saveGames`, `.body`, `ImportedGame`, `FileStore`, `StatisticsView.swift`, `Plan`, `RecommendationsView`, `SharedDataProvider`, `AchievementCategory`, `Sticker`, `Game`, `.addPlaySession`, `SwiftUI`, `Game`, `makeIsolatedStore`, `ListDetailViewFromProfile`, `Foundation`, `GameDetailHeader`, `GameStoreTests`, `LinkPlatformSheet`, `.refreshPlayStationGames`, `.stickers`, `FileStoreTests`, `.saveGameLists`, `BackupContent`, `DiscoverCache`, `iCloudSyncView`, `.distinct`?**
  _High betweenness centrality (0.117) - this node is a cross-community bridge._
- **Are the 37 inferred relationships involving `GameStore` (e.g. with `.recentlyUnlocked` and `.unlockedCount`) actually correct?**
  _`GameStore` has 37 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.progressPercentage`, `collection`, `time` to the rest of the system?**
  _464 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `CachedAsyncImage` be split into smaller, more focused modules?**
  _Cohesion score 0.06790890269151138 - nodes in this community are weakly interconnected._
- **Why does `Game` connect `Game` to `CachedAsyncImage`, `.makeCase`, `GameStore`, `ShelfPosterLayout`, `GameDetailSections.swift`, `RemoteLibraryGame`, `LibraryView`, `DiaryView.swift`, `View`, `OnboardingView`, `SleeveBack`, `GameList`, `BacklogPriority`, `UserProfile`, `GameShareCard`, `Codable`, `.earned`, `StatisticsView.swift`, `GamesPerMonthChart`, `Game`, `Game`, `MoodTag`, `StickerService`, `GameDetailHeader`, `StarRow`, `GameStatus`, `ShelfViews.swift`, `AdditionalStatsView`, `.distinct`?**
  _High betweenness centrality (0.114) - this node is a cross-community bridge._
- **Are the 46 inferred relationships involving `Game` (e.g. with `.earned()` and `.push()`) actually correct?**
  _`Game` has 46 INFERRED edges - model-reasoned connections that need verification._
- **Should `.makeCase` be split into smaller, more focused modules?**
  _Cohesion score 0.14461538461538462 - nodes in this community are weakly interconnected._