# Graph Report - Gameboxd  (2026-12-24)

## Corpus Check
- 122 files · ~102,820 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 21 file(s) not represented in the graph (top: .ttf 5, .plist 3, (none) 2)

## Summary
- 2602 nodes · 5999 edges · 150 communities (109 shown, 41 thin omitted)
- Extraction: 90% EXTRACTED · 10% INFERRED · 0% AMBIGUOUS · INFERRED: 589 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `edcf9d5e`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- CachedAsyncImage
- .makeCase
- GameStore
- GoalType
- TimerManager
- SearchView
- Backend
- ShelfPosterLayout
- ProfileView.swift
- SpineFace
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
- FrontPrint
- env
- PlaySessionLiveActivity.swift
- UserProfile
- GameShareCard
- Typography
- Achievement
- GameboxdApp
- ImportedGame
- StickerMaker
- EmptyState
- AccountService
- LibraryView
- AuthView
- RAWGService
- Codable
- .saveGames
- Decodable
- String
- .earned
- CodingKeys
- .body
- SpineFont
- CaseIterable
- FileStore
- StatisticsView.swift
- ShelfViews.swift
- CodingKeys
- GamesPerMonthChart
- SwiftUI
- Plan
- GameDetailView
- SteamService.swift
- StickerView
- CodingKeys
- AboutSection
- BackupContent
- lib.js
- Sticker
- ComparisonSubRatingRow
- screenshots
- GameboxdWidget.swift
- Gameboxd
- .url
- PlayStationService.swift
- PEGIBadge
- CasePrint.swift
- AddPlaySessionView
- SwiftUI
- Game
- makeIsolatedStore
- MoodTag
- GameCard
- OnlineBackup
- SteamAchievementsSection
- StickerService
- GameDetailHeader
- AccountError
- GameStoreTests
- PlatformChart
- PlayTimerOverlay
- .stickers
- FileStoreTests
- CustomTagsView
- CodingKeys
- ShelfTip
- SecurityManager
- StudioMark
- Kind
- String
- ChartType
- NotificationsSettingsView
- StarRow
- String
- GameStatus
- NoRedirects
- Section
- PSNTokenStore
- Foundation
- Kind
- CodingKeys
- .body
- LibrarySyncTests
- SortOption
- iCloudSyncView
- YearInReviewView
- ShareSheet
- UsernameSetupView
- CodingKeys
- FlowLayout
- .score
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
- AdditionalStatsView
- SteamServiceError
- TogglePlaySessionIntent
- .run
- AccountSpacesTests
- CLAUDE.md
- start.sh
- .distinct
- SteamAchievementInfo
- .stop
- Kwestd
- BackendConfig
- .body
- .signIn
- PlayerLibrarySection
- XCTestCase
- Font.TextStyle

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

## Communities (150 total, 41 thin omitted)

### Community 0 - "CachedAsyncImage"
Cohesion: 0.08
Nodes (16): CoreImage, CoreImage.CIFilterBuiltins, CachedAsyncImage, .body, ImageCache, SleeveGeometry, SpineArt, .cost (+8 more)

### Community 1 - ".makeCase"
Cohesion: 0.05
Nodes (27): CoreMotion, TiltMotion, CaseMesh, ProfileStep, Stop, CaseSolid, .insertHeight, .panel (+19 more)

### Community 2 - "GameStore"
Cohesion: 0.07
Nodes (16): .lockedAchievements, .unlockedAchievements, DiscoverCache, GameStore, .achievementAlerts, StorageKeys, .averageRating, .backlog (+8 more)

### Community 3 - "GoalType"
Cohesion: 0.06
Nodes (34): GoalSuggestion, GoalSuggestions, GoalType, backlogCleared, .description, gamesCompleted, hoursPlayed, .icon (+26 more)

### Community 4 - "TimerManager"
Cohesion: 0.18
Nodes (6): TimerManager, .activityState, .elapsedMinutes, .formattedTime, SavedSession, .pauseResumeButton

### Community 5 - "SearchView"
Cohesion: 0.19
Nodes (6): SearchEmptyStateView, .body, SearchResultRow, SearchView, .isPending, .query

### Community 6 - "Backend"
Cohesion: 0.09
Nodes (11): Backend, ErrorAnswer, Field, Page, .token, BackendError, .errorDescription, TokenStore (+3 more)

### Community 7 - "ShelfPosterLayout"
Cohesion: 0.10
Nodes (13): .capHeight, .caseHeight, .spineCorner, .spineWidth, PlatformBand, ShelfPoster, .body, ShelfPosterLayout (+5 more)

### Community 8 - "ProfileView.swift"
Cohesion: 0.09
Nodes (27): .preview, GameStore, .accountPhotoURL, ListDetailViewFromProfile, .gamesInList, ListPreviewCard, .body, MyListsSection (+19 more)

### Community 9 - "SpineFace"
Cohesion: 0.21
Nodes (6): SpineFace, Ground, black, nintendoRed, solid, wrap

### Community 10 - "steps"
Cohesion: 0.07
Nodes (35): name, runs-on, steps, concurrency, cancel-in-progress, group, jobs, build-and-test (+27 more)

### Community 11 - "Game"
Cohesion: 0.10
Nodes (29): BacklogPriority, .color, high, .icon, low, medium, .sortOrder, urgent (+21 more)

### Community 12 - "GameDetailSections.swift"
Cohesion: 0.10
Nodes (23): DetailSectionTitle, .body, GameJournalSection, .body, PlayDetailsSection, .body, ReviewSection, .body (+15 more)

### Community 13 - "UUID"
Cohesion: 0.14
Nodes (5): LibrarySync, LibraryChange, RemoteLibraryGame, .asGame, .id

### Community 14 - ".body"
Cohesion: 0.13
Nodes (19): PressableCardStyle, AdvancedFiltersSheet, .body, EmptyStateView, .body, .emptyMessage, FilterButton, .body (+11 more)

### Community 15 - "IGDBService"
Cohesion: 0.14
Nodes (9): Empty, IGDBService, Character, Game, .isConfigured, SearchResult, Cover, StickerArt (+1 more)

### Community 16 - "SocialService"
Cohesion: 0.15
Nodes (6): SocialService, .hasLegacyPrivateChoice, .isSharing, .myId, SteamLinkResponse, .isFollowing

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
Cohesion: 0.10
Nodes (25): RemoteProfile, .body, ActivityRow, .body, .sentenceVerb, .verb, .who, FollowButton (+17 more)

### Community 21 - "SleeveBack"
Cohesion: 0.10
Nodes (20): HapticManager, BackFeature, CaseSleeve, .body, PlaySticker, .body, .shows, SleeveBack (+12 more)

### Community 22 - "GameList"
Cohesion: 0.15
Nodes (15): GameList, .color, AddGameToListView, .availableGames, CreateListView, .body, .isEditing, ListDetailView (+7 more)

### Community 23 - "CaseFront"
Cohesion: 0.13
Nodes (12): CaseFront, .insert, .panel, CaseOptics, CaseSpec, PlatformBand.Kind, .isDVD, .isSwitch (+4 more)

### Community 24 - "FrontPrint"
Cohesion: 0.39
Nodes (3): FrontPrint, .body, .body

### Community 25 - "env"
Cohesion: 0.07
Nodes (26): description, required, env, ARCHIVE_PATH, EXPORT_PATH, KEYCHAIN, KEYCHAIN_PASSWORD, PROJECT (+18 more)

### Community 26 - "PlaySessionLiveActivity.swift"
Cohesion: 0.17
Nodes (9): ActivityKit, AppIntents, PlaySessionAttributes, LockScreenView, .body, PauseButton, .body, SessionTimeText (+1 more)

### Community 27 - "UserProfile"
Cohesion: 0.14
Nodes (10): UserProfile, .themeColor, EditProfileView, .body, .trimmedName, GameArtPicker, .body, PlatformChip (+2 more)

### Community 28 - "GameShareCard"
Cohesion: 0.16
Nodes (10): GameShareCard, .backgroundColor, .body, .textColor, ShareCardView, ShareCardStyle, dark, gradient (+2 more)

### Community 29 - "Typography"
Cohesion: 0.16
Nodes (20): DS, Colors, Radius, Spacing, Typography, .body, .bodyLarge, .bodyMedium (+12 more)

### Community 30 - "Achievement"
Cohesion: 0.06
Nodes (38): AchievementToast, .body, ContentView, .body, Achievement, .progressPercentage, AchievementCategory, collection (+30 more)

### Community 32 - "ImportedGame"
Cohesion: 0.06
Nodes (38): AuthenticationServices, GamingPlatform, .accentColor, .color, .description, .icon, .id, playstation (+30 more)

### Community 33 - "StickerMaker"
Cohesion: 0.19
Nodes (3): StickerMaker, Cutout, Print

### Community 34 - "EmptyState"
Cohesion: 0.19
Nodes (16): CoreText, EmptyState, .body, MetricCard, .body, PillSegmentedControl, .body, PrimaryButton (+8 more)

### Community 35 - "AccountService"
Cohesion: 0.21
Nodes (5): AccountService, AuthAnswer, Availability, .isSignedIn, MailStatus

### Community 36 - "LibraryView"
Cohesion: 0.15
Nodes (13): LibraryView, .activeFiltersCount, .availableGenres, .availablePlatforms, .availableYears, .filteredGames, .gameCountLabel, .shelfGames (+5 more)

### Community 37 - "AuthView"
Cohesion: 0.14
Nodes (15): AuthSecureField, .body, AuthTextField, .body, AuthView, AlertContent, .body, .normalizedUsername (+7 more)

### Community 38 - "RAWGService"
Cohesion: 0.15
Nodes (7): Shelf, newReleases, topRated, trending, upcoming, RAWGService, .hasValidAPIKey

### Community 39 - "Codable"
Cohesion: 0.28
Nodes (16): Combine, RAWGConfig, .apiKey, RAWGDeveloper, RAWGEsrbRating, RAWGGame, RAWGGameDetail, RAWGGameResponse (+8 more)

### Community 41 - "Decodable"
Cohesion: 0.23
Nodes (5): IGDBCatalog, Entry, Company, Cover, Named

### Community 42 - "String"
Cohesion: 0.36
Nodes (4): Follow, NewActivity, NewFollow, RemoteActivity

### Community 44 - "CodingKeys"
Cohesion: 0.08
Nodes (25): CodingKeys, backgroundImage, description, descriptionRaw, developers, esrbRating, genres, id (+17 more)

### Community 45 - ".body"
Cohesion: 0.17
Nodes (11): APIKeyWarningView, .body, BacklogSuggestion, DiscoverView, .body, EndcapFeature, .body, StoreShelf (+3 more)

### Community 46 - "SpineFont"
Cohesion: 0.19
Nodes (10): SpineFont, bigShoulders, compressed, futura, helvetica, Lines, nintendo, .tracking (+2 more)

### Community 47 - "CaseIterable"
Cohesion: 0.18
Nodes (10): ProfileSection, .icon, .id, lists, stickers, .title, year, DiaryViewMode (+2 more)

### Community 50 - "StatisticsView.swift"
Cohesion: 0.16
Nodes (16): Charts, ChartTypeButton, .body, GamingHabitsView, .body, .favoritePlatform, .mostPlayedGenre, HabitCard (+8 more)

### Community 51 - "ShelfViews.swift"
Cohesion: 0.13
Nodes (24): BlankFront, CaseCap, CaseCastShadow, .body, CaseContactShadow, .body, CaseFilm, .body (+16 more)

### Community 52 - "CodingKeys"
Cohesion: 0.11
Nodes (19): CodingKeys, backgroundImage, backgroundImageAdditional, descriptionRaw, developers, esrbRating, genres, id (+11 more)

### Community 53 - "GamesPerMonthChart"
Cohesion: 0.16
Nodes (12): ChartContainer, .body, .chartTitle, GamesPerMonthChart, .body, .monthlyData, GenreChart, .body (+4 more)

### Community 54 - "SwiftUI"
Cohesion: 0.15
Nodes (10): AboutView, .body, AppIconPickerView, .body, DataInfoRow, .body, SettingsRow, .body (+2 more)

### Community 55 - "Plan"
Cohesion: 0.17
Nodes (4): SteamSessionSuggestion, SteamSyncRules, Plan, SteamSyncTests

### Community 56 - "GameDetailView"
Cohesion: 0.31
Nodes (8): FaceOutCase, .body, .shelf, .body, GameDetailView, .hasUnsavedChanges, .isInLibrary, .body

### Community 57 - "SteamService.swift"
Cohesion: 0.18
Nodes (16): SteamAchievement, SteamConfig, .isConfigured, SteamGame, .coverURL, .headerURL, .lastPlayedDate, SteamOwnedGames (+8 more)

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
Cohesion: 0.19
Nodes (5): CustomTag, .color, BackupContent, ExportData, OnlineBackupTests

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

### Community 66 - "GameboxdWidget.swift"
Cohesion: 0.07
Nodes (31): SharedDataProvider, Keys, Snapshot, WidgetGame, BacklogPickEntry, BacklogPickProvider, BacklogPickWidget, .body (+23 more)

### Community 69 - "PlayStationService.swift"
Cohesion: 0.21
Nodes (13): PSNGameListResponse, PSNGameTitle, PSNPlayedTitle, Concept, PSNPlayedTitlesResponse, PSNTrophyCounts, .total, PSNTrophyListResponse (+5 more)

### Community 70 - "PEGIBadge"
Cohesion: 0.22
Nodes (6): PEGIBadge, .body, .color, .body, .body, .body

### Community 71 - "CasePrint.swift"
Cohesion: 0.22
Nodes (10): CaseHeader, .body, PrintGrain, SpineHeader, .body, SwitchMark, .body, XboxSphere (+2 more)

### Community 72 - "AddPlaySessionView"
Cohesion: 0.22
Nodes (7): AddPlaySessionView, .body, .canSave, .gameHeader, GamePickerView, .body, .filteredGames

### Community 73 - "SwiftUI"
Cohesion: 0.19
Nodes (4): EnvironmentValues, SwiftUI, TipKit, UserNotifications

### Community 76 - "MoodTag"
Cohesion: 0.15
Nodes (13): MoodTag, addictive, beautiful, challenging, .color, emotional, fun, .icon (+5 more)

### Community 77 - "GameCard"
Cohesion: 0.40
Nodes (4): CompactGameCard, .body, GameCard, .body

### Community 78 - "OnlineBackup"
Cohesion: 0.17
Nodes (5): CryptoKit, OnlineBackup, .isOn, Record, State

### Community 79 - "SteamAchievementsSection"
Cohesion: 0.24
Nodes (4): SteamAchievementsSection, .body, SteamSuggestionsBanner, .body

### Community 81 - "GameDetailHeader"
Cohesion: 0.14
Nodes (11): AddToListSheet, .body, GameDetailHeader, .ratingLabel, .subtitle, ShotIndex, PlatformPicker, .band (+3 more)

### Community 82 - "AccountError"
Cohesion: 0.13
Nodes (10): AccountError, confirmEmail, .errorDescription, invalidUsername, message, noMailServer, notConfigured, usernameTaken (+2 more)

### Community 84 - "PlatformChart"
Cohesion: 0.47
Nodes (3): PlatformChart, .body, .platformData

### Community 85 - "PlayTimerOverlay"
Cohesion: 0.20
Nodes (7): PlayTimerOverlay, .body, .overlayBackground, .overlayBorder, .stopButton, SessionAccessory, .body

### Community 87 - ".stickers"
Cohesion: 0.31
Nodes (5): albumEntries(), StickerAlbumSection, .body, StickerAlbumView, .body

### Community 90 - "CodingKeys"
Cohesion: 0.18
Nodes (11): CodingKeys, createdAt, expand, gameCoverURL, gameTitle, id, kind, minutes (+3 more)

### Community 91 - "ShelfTip"
Cohesion: 0.22
Nodes (8): ShelfTip, .image, .message, .title, SpinCaseTip, .image, .message, .title

### Community 92 - "SecurityManager"
Cohesion: 0.19
Nodes (4): SecurityManager, .isFormValid, SecurityManagerTests, Under the hood

### Community 93 - "StudioMark"
Cohesion: 0.22
Nodes (8): StudioMark, .body, .nintendo, Style, name, nintendo, playstationStudios, xboxGameStudios

### Community 94 - "Kind"
Cohesion: 0.20
Nodes (10): Kind, mac, mobile, pc, ps4, ps5, switch1, switch2 (+2 more)

### Community 95 - "String"
Cohesion: 0.19
Nodes (3): PSNLibrary, PSNUserProfileResponse, Avatar

### Community 96 - "ChartType"
Cohesion: 0.33
Nodes (6): ChartType, byGenre, byPlatform, byRating, byStatus, gamesPerMonth

### Community 97 - "NotificationsSettingsView"
Cohesion: 0.33
Nodes (4): NotificationsSettingsView, .body, .notificationStatusColor, .notificationStatusText

### Community 98 - "StarRow"
Cohesion: 0.07
Nodes (21): .body, StarRating, .body, .shown, .step, StarRow, .body, Stars (+13 more)

### Community 99 - "String"
Cohesion: 0.46
Nodes (3): SteamPlayerSummary, SteamRequest, SteamService

### Community 101 - "GameStatus"
Cohesion: 0.17
Nodes (10): GameStatus, .color, completed, .icon, none, platinum, playing, shelved (+2 more)

### Community 103 - "Section"
Cohesion: 0.15
Nodes (13): GameSpine, Shelf, ShelfLabel, .body, ShelfLibrary, .body, Section, .sections (+5 more)

### Community 106 - "Kind"
Cohesion: 0.25
Nodes (8): Kind, added, completed, platinum, played, rated, reviewed, .verb

### Community 107 - "CodingKeys"
Cohesion: 0.25
Nodes (8): CodingKeys, avatarURL, bio, displayName, id, isPublic, steamId, username

### Community 110 - "SortOption"
Cohesion: 0.29
Nodes (7): SortOption, playtime, priority, rating, recent, title, year

### Community 111 - "iCloudSyncView"
Cohesion: 0.19
Nodes (9): iCloudSyncView, .body, SyncStatus, .color, error, .icon, idle, success (+1 more)

### Community 112 - "YearInReviewView"
Cohesion: 0.18
Nodes (11): GoalNotches, .body, ProfileNavRow, .body, YearInReviewView, .stats, .years, YearStorySection (+3 more)

### Community 114 - "UsernameSetupView"
Cohesion: 0.19
Nodes (6): UsernameSetupView, .avatarStep, .body, .canProceed, .platformStep, .usernameStep

### Community 115 - "CodingKeys"
Cohesion: 0.50
Nodes (4): CodingKeys, accountId, earnedTrophies, trophyLevel

### Community 117 - ".score"
Cohesion: 0.20
Nodes (4): UIColor, Color, metacriticColor(), .body

### Community 118 - "PlayStationService"
Cohesion: 0.29
Nodes (3): PlayStationService, TokenResponse, PSNProfileResponse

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

### Community 131 - "TogglePlaySessionIntent"
Cohesion: 0.25
Nodes (3): PlaySessionControl, TogglePlaySessionIntent, .body

### Community 143 - "Kwestd"
Cohesion: 0.29
Nodes (6): Credits, Getting started, Kwestd, Project status, Project structure, What it does

### Community 144 - "BackendConfig"
Cohesion: 0.40
Nodes (3): BackendConfig, .isConfigured, .url

### Community 145 - ".body"
Cohesion: 0.47
Nodes (3): MainTabView, .body, SessionAccessoryModifier

### Community 147 - "PlayerLibrarySection"
Cohesion: 0.40
Nodes (5): PlayerLibrarySection, .body, RemoteCover, RemoteGameSheet, .body

## Knowledge Gaps
- **480 isolated node(s):** `none`, `wantToPlay`, `playing`, `completed`, `shelved` (+475 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 805 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **41 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `GameStore` connect `GameStore` to `GoalType`, `ProfileView.swift`, `Game`, `DiaryView.swift`, `GameList`, `UserProfile`, `Achievement`, `GameboxdApp`, `ImportedGame`, `.saveGames`, `.load`, `FileStore`, `Plan`, `BackupContent`, `Sticker`, `GameboxdWidget.swift`, `SwiftUI`, `Game`, `makeIsolatedStore`, `OnlineBackup`, `GameStoreTests`, `.refreshPlayStationGames`, `.stickers`, `FileStoreTests`, `GameStatus`, `LibrarySyncTests`, `.run`, `.deleteAllData`?**
  _High betweenness centrality (0.127) - this node is a cross-community bridge._
- **Are the 15 inferred relationships involving `GameStore` (e.g. with `.recentlyUnlocked` and `.unlockedCount`) actually correct?**
  _`GameStore` has 15 INFERRED edges - model-reasoned connections that need verification._
- **What connects `none`, `wantToPlay`, `playing` to the rest of the system?**
  _480 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `CachedAsyncImage` be split into smaller, more focused modules?**
  _Cohesion score 0.07885304659498207 - nodes in this community are weakly interconnected._
- **Why does `SwiftUI` connect `SwiftUI` to `CachedAsyncImage`, `.makeCase`, `GoalType`, `SearchView`, `ShelfPosterLayout`, `ProfileView.swift`, `Game`, `GameDetailSections.swift`, `UUID`, `.body`, `DiaryView.swift`, `View`, `OnboardingView`, `SocialView`, `SleeveBack`, `GameList`, `CaseFront`, `PlaySessionLiveActivity.swift`, `UserProfile`, `GameShareCard`, `Achievement`, `GameboxdApp`, `ImportedGame`, `EmptyState`, `AuthView`, `Codable`, `.body`, `StatisticsView.swift`, `ShelfViews.swift`, `SwiftUI`, `StickerView`, `GameboxdWidget.swift`, `Gameboxd`, `CasePrint.swift`, `GameCard`, `SteamAchievementsSection`, `GameDetailHeader`, `PlayTimerOverlay`, `.stickers`, `StarRow`, `UsernameSetupView`, `.score`, `.body`?**
  _High betweenness centrality (0.103) - this node is a cross-community bridge._
- **Are the 45 inferred relationships involving `Game` (e.g. with `.earned()` and `.push()`) actually correct?**
  _`Game` has 45 INFERRED edges - model-reasoned connections that need verification._
- **Should `.makeCase` be split into smaller, more focused modules?**
  _Cohesion score 0.05117117117117117 - nodes in this community are weakly interconnected._