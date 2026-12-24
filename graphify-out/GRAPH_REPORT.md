# Graph Report - Gameboxd  (2026-12-24)

## Corpus Check
- 131 files · ~110,365 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 23 file(s) not represented in the graph (top: .ttf 5, .plist 3, .xcstrings 3)

## Summary
- 2744 nodes · 6451 edges · 154 communities (118 shown, 36 thin omitted)
- Extraction: 89% EXTRACTED · 11% INFERRED · 0% AMBIGUOUS · INFERRED: 732 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `c12d881c`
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
- String
- .saveGames
- .earned
- CodingKeys
- .body
- GameDetailView
- ImportedGame
- FileStore
- StatisticsView.swift
- YearlyGoalWidgetView
- SharedDataProvider
- EmptyState
- SwiftUI
- Plan
- RecommendationsView
- SteamService.swift
- StickerView
- GameStoreTests
- .signIn
- XCTestCase
- lib.js
- Sticker
- PlayTimerOverlay
- screenshots
- GameboxdWidget.swift
- Gameboxd
- LinkedAccount
- PlayStationService.swift
- Game
- CGFloat
- Decodable
- SwiftUI
- PlayStationService
- makeIsolatedStore
- MoodTag
- AchievementsView.swift
- OnlineBackup
- AchievementCategory
- StickerService
- GameDetailHeader
- AccountError
- LegalPage
- ShelfTip
- LinkPlatformSheet
- ImportedGame
- .stickers
- FileStoreTests
- .merge
- CodingKeys
- .distinct
- YearInReviewView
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
- PSNTokenStore
- RemoteLibraryGame
- AddPlaySessionView
- CodingKeys
- ci.yml
- CodingKey
- XCTestCase
- iCloudSyncView
- .publish
- ShareSheet
- BackupContent
- CodingKeys
- Kwestd
- .init
- ProfileSection
- BacklogPickWidgetView
- steps
- Foundation
- 4_half_stars.js
- screenshots-from-log.sh
- PlayStationServiceError
- PlaySessionAttributes
- .swiftlint.yml
- .refreshPlayStationGames
- StarsTests
- SteamServiceError
- check-archive.py
- smoke-test.sh script
- ListDetailViewFromProfile
- CLAUDE.md
- start.sh
- BackendDecodingTests
- 5_reactions.js
- check-translations.py
- AchievementProgressHeader
- PlankTop
- ViewStyle
- CategoryFilterButton
- PlaySession
- AvatarKind
- .score
- with
- Font.TextStyle
- Step
- testflight.sh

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

## Communities (154 total, 36 thin omitted)

### Community 0 - "CachedAsyncImage"
Cohesion: 0.07
Nodes (16): CoreImage, CoreImage.CIFilterBuiltins, CachedAsyncImage, .body, ImageCache, UIColor, Color, metacriticColor() (+8 more)

### Community 1 - ".makeCase"
Cohesion: 0.05
Nodes (25): CoreMotion, TiltMotion, CaseMesh, ProfileStep, Stop, CaseSolid, .insertHeight, .panel (+17 more)

### Community 2 - "GameStore"
Cohesion: 0.07
Nodes (18): .lockedAchievements, .unlockedAchievements, DiscoverCache, GameStore, .achievementAlerts, StorageKeys, .averageRating, .backlog (+10 more)

### Community 3 - "GoalType"
Cohesion: 0.06
Nodes (34): GoalSuggestion, GoalSuggestions, GoalType, backlogCleared, .description, gamesCompleted, hoursPlayed, .icon (+26 more)

### Community 4 - "TimerManager"
Cohesion: 0.15
Nodes (7): TimerManager, .activityState, .elapsedMinutes, .formattedTime, SavedSession, .pauseResumeButton, TimerManagerTests

### Community 5 - "UsernameSetupView"
Cohesion: 0.06
Nodes (17): MainTabView, .body, SessionAccessoryModifier, FlowLayout, FlowResult, SearchEmptyStateView, .body, SearchResultRow (+9 more)

### Community 6 - "Backend"
Cohesion: 0.10
Nodes (12): Backend, ErrorAnswer, Field, Page, .token, BackendConfig, .isConfigured, .url (+4 more)

### Community 7 - "ShelfPosterLayout"
Cohesion: 0.12
Nodes (10): ShelfPoster, .body, ShelfPosterLayout, Row, .games, ShelfPosterView, .body, .facts (+2 more)

### Community 8 - "ProfileView.swift"
Cohesion: 0.13
Nodes (17): .preview, MyListsSection, ProfileAvatar, .body, .emoji, .gameArt, ProfileBanner, .body (+9 more)

### Community 9 - "SpineFace"
Cohesion: 0.11
Nodes (16): SpineArt, .cost, .capHeight, .caseHeight, .spineCorner, .spineWidth, .body, PlatformBand (+8 more)

### Community 10 - "jobs"
Cohesion: 0.15
Nodes (13): name, runs-on, name, runs-on, jobs, archive, build-and-test, server (+5 more)

### Community 11 - "Game"
Cohesion: 0.14
Nodes (18): formatDuration(), Game, .artURL, .coverColor, .daysSinceStarted, .formattedPlayTime, .pegi, GameList (+10 more)

### Community 12 - ".body"
Cohesion: 0.08
Nodes (30): AboutSection, .body, .dash, .developer, .release, DetailSectionTitle, .body, ExpandableText (+22 more)

### Community 13 - "CodingKeys"
Cohesion: 0.12
Nodes (17): CodingKeys, completedAt, completion, coverURL, gameId, genres, isFavorite, isSpoiler (+9 more)

### Community 14 - ".body"
Cohesion: 0.12
Nodes (18): PressableCardStyle, AdvancedFiltersSheet, .body, EmptyStateView, .body, .emptyMessage, FilterButton, .body (+10 more)

### Community 15 - "IGDBService"
Cohesion: 0.14
Nodes (8): IGDBService, Character, Game, .isConfigured, SearchResult, Cover, StickerArt, IGDBServiceTests

### Community 16 - "SocialService"
Cohesion: 0.15
Nodes (10): UUID, .serverId, SocialService, .hasLegacyPrivateChoice, .myId, .body, .body, .body (+2 more)

### Community 17 - "DiaryView.swift"
Cohesion: 0.11
Nodes (21): Date, .monthTitle, CalendarDayCell, .body, .dayNumber, CustomCalendarView, .body, .daysInMonth (+13 more)

### Community 18 - "View"
Cohesion: 0.10
Nodes (29): ComparisonCard, ComparisonCover, ComparisonSubRatingRow, .body, .leftIsWinner, .rightIsWinner, ComparisonValueCell, .body (+21 more)

### Community 19 - "OnboardingView"
Cohesion: 0.14
Nodes (19): BigButton, .body, CaseFan, .body, Hint, .body, OnboardingView, .choices (+11 more)

### Community 20 - "RemoteProfile"
Cohesion: 0.11
Nodes (22): .body, ActivityRow, .hasReactionBar, .sentenceVerb, .verb, .who, FollowButton, NowPlayingStrip (+14 more)

### Community 21 - "SleeveBack"
Cohesion: 0.09
Nodes (23): HapticManager, BackFeature, Barcode, .body, CaseSleeve, .body, PlaySticker, .body (+15 more)

### Community 22 - "GameList"
Cohesion: 0.13
Nodes (12): AddGameToListView, .availableGames, CreateListView, .body, .isEditing, ListDetailView, .body, .games (+4 more)

### Community 23 - "ShelfViews.swift"
Cohesion: 0.10
Nodes (35): CaseCap, CaseCastShadow, .body, CaseContactShadow, .body, CaseFilm, .body, CaseInsert (+27 more)

### Community 24 - "BacklogPriority"
Cohesion: 0.08
Nodes (24): .label, LocalizedLabel, .label, DiaryViewMode, calendar, list, ShareCardStyle, dark (+16 more)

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
Cohesion: 0.20
Nodes (16): Typography, .body, .bodyLarge, .bodyMedium, .caption, .captionMedium, .glyph, .headline (+8 more)

### Community 30 - ".body"
Cohesion: 0.17
Nodes (10): AchievementToast, .body, ContentView, .body, Achievement, .progressPercentage, AchievementsView, .filteredAchievements (+2 more)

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
Cohesion: 0.17
Nodes (7): AccountService, AuthAnswer, Availability, .isSignedIn, MailStatus, RemoteProfile, SteamLinkResponse

### Community 36 - "CodingKeys"
Cohesion: 0.11
Nodes (19): CodingKeys, backgroundImage, backgroundImageAdditional, descriptionRaw, developers, esrbRating, genres, id (+11 more)

### Community 37 - "AuthView"
Cohesion: 0.10
Nodes (17): .isSharing, AuthSecureField, .body, AuthTextField, .body, AuthView, AlertContent, .body (+9 more)

### Community 38 - "RAWGService"
Cohesion: 0.13
Nodes (8): IGDBCatalog, Shelf, newReleases, topRated, trending, upcoming, RAWGService, .hasValidAPIKey

### Community 39 - "Codable"
Cohesion: 0.30
Nodes (16): Combine, RAWGConfig, .apiKey, RAWGDeveloper, RAWGEsrbRating, RAWGGame, RAWGGameDetail, RAWGGameResponse (+8 more)

### Community 40 - "RemoteComment"
Cohesion: 0.11
Nodes (18): RemoteComment, .author, BlockedPlayerNotice, .body, BlockedPlayersView, CommentRow, CommentsView, .body (+10 more)

### Community 41 - "String"
Cohesion: 0.09
Nodes (25): Block, Follow, NewActivity, NewFollow, RecordId, RemoteActivity, Kind, added (+17 more)

### Community 44 - "CodingKeys"
Cohesion: 0.10
Nodes (20): CodingKeys, backgroundImage, description, descriptionRaw, developers, esrbRating, genres, id (+12 more)

### Community 45 - ".body"
Cohesion: 0.18
Nodes (10): APIKeyWarningView, .body, BacklogSuggestion, DiscoverView, .body, EndcapFeature, StoreShelf, .body (+2 more)

### Community 46 - "GameDetailView"
Cohesion: 0.22
Nodes (7): .body, .body, .shelf, GameDetailView, .hasUnsavedChanges, .isInLibrary, .body

### Community 48 - "ImportedGame"
Cohesion: 0.16
Nodes (13): AuthenticationServices, AddAllImportedButton, .body, AllImportedGamesView, .body, .filteredGames, ConnectedAccountCard, .body (+5 more)

### Community 49 - "FileStore"
Cohesion: 0.18
Nodes (3): FileStore, .hasData, .signedOut

### Community 50 - "StatisticsView.swift"
Cohesion: 0.07
Nodes (39): Charts, AdditionalStatsView, .body, .completionRate, ChartContainer, .body, .chartTitle, ChartTypeButton (+31 more)

### Community 51 - "YearlyGoalWidgetView"
Cohesion: 0.17
Nodes (12): BacklogPickWidget, .body, CurrentGameWidget, .body, GameboxdWidgets, .body, YearlyGoalWidget, .body (+4 more)

### Community 52 - "SharedDataProvider"
Cohesion: 0.23
Nodes (5): SharedDataProvider, Keys, Snapshot, WidgetGame, WidgetKit

### Community 53 - "EmptyState"
Cohesion: 0.16
Nodes (17): CoreText, CardStyle, EmptyState, .body, MetricCard, .body, PillSegmentedControl, .body (+9 more)

### Community 54 - "SwiftUI"
Cohesion: 0.17
Nodes (8): AboutView, .body, DataInfoRow, .body, SettingsRow, .body, SettingsView, .body

### Community 55 - "Plan"
Cohesion: 0.09
Nodes (10): SteamSessionSuggestion, SteamSync, SteamSyncRules, Plan, SteamAchievementsSection, .body, SteamSuggestionsBanner, .body (+2 more)

### Community 56 - "RecommendationsView"
Cohesion: 0.21
Nodes (10): LoadingRecommendationsView, .body, RecommendationGameCard, .body, .isInLibrary, RecommendationSection, RecommendationSectionView, .body (+2 more)

### Community 57 - "SteamService.swift"
Cohesion: 0.14
Nodes (21): SteamAchievement, SteamAchievementInfo, SteamConfig, .isConfigured, SteamGame, .coverURL, .headerURL, .lastPlayedDate (+13 more)

### Community 58 - "StickerView"
Cohesion: 0.15
Nodes (9): CopiedBadge, .body, copyPNG(), HoloSheen, LockedStickerSlot, .body, StickerView, .art (+1 more)

### Community 60 - ".signIn"
Cohesion: 0.17
Nodes (3): NoRedirects, PlayStationConfig, .signInURL

### Community 61 - "XCTestCase"
Cohesion: 0.17
Nodes (4): SecurityManager, .isFormValid, SecurityManagerTests, Under the hood

### Community 62 - "lib.js"
Cohesion: 0.17
Nodes (18): baseURL(), callbackURL(), checkProfileWords(), env(), igdb(), igdbToken(), isOffensive(), isOffensiveName() (+10 more)

### Community 63 - "Sticker"
Cohesion: 0.13
Nodes (12): Sticker, .hasArt, .isHolo, .isOutOfArt, Reason, completed, .isPlaytime, .label (+4 more)

### Community 64 - "PlayTimerOverlay"
Cohesion: 0.20
Nodes (7): PlayTimerOverlay, .body, .overlayBackground, .overlayBorder, .stopButton, SessionAccessory, .body

### Community 65 - "screenshots"
Cohesion: 0.09
Nodes (22): RAWG_API_KEY, jobs, screenshots, name, on, pull_request, workflow_dispatch, contents (+14 more)

### Community 66 - "GameboxdWidget.swift"
Cohesion: 0.20
Nodes (7): BacklogPickEntry, BacklogPickProvider, CurrentGameEntry, CurrentGameProvider, YearlyGoalEntry, .progress, YearlyGoalProvider

### Community 67 - "Gameboxd"
Cohesion: 0.16
Nodes (4): Gameboxd, AppLocaleTests, .isFrench, XCTest

### Community 68 - "LinkedAccount"
Cohesion: 0.36
Nodes (5): LinkedAccount, LinkedAccountsView, .body, .connectedAccountsSection, .headerSection

### Community 69 - "PlayStationService.swift"
Cohesion: 0.22
Nodes (12): PSNGameListResponse, PSNGameTitle, PSNPlayedTitle, Concept, PSNPlayedTitlesResponse, PSNProfileResponse, PSNTrophyCounts, .total (+4 more)

### Community 70 - "Game"
Cohesion: 0.22
Nodes (4): .games, ShowcasePicker, .body, .candidates

### Community 71 - "CGFloat"
Cohesion: 0.07
Nodes (35): CaseHeader, .body, FrontPrint, PEGIBadge, .body, .color, PrintGrain, SpineFont (+27 more)

### Community 72 - "Decodable"
Cohesion: 0.23
Nodes (8): Empty, Entry, Company, Cover, Named, TokenResponse, PSNTrophyListResponse, Trophy

### Community 75 - "makeIsolatedStore"
Cohesion: 0.18
Nodes (3): AccountSpacesTests, makeIsolatedStore(), PSNLibraryTests

### Community 76 - "MoodTag"
Cohesion: 0.15
Nodes (13): MoodTag, addictive, beautiful, challenging, .color, emotional, fun, .icon (+5 more)

### Community 77 - "AchievementsView.swift"
Cohesion: 0.23
Nodes (12): AchievementCard, .body, .color, achievementColor(), AchievementDetailSheet, .body, .color, .body (+4 more)

### Community 78 - "OnlineBackup"
Cohesion: 0.21
Nodes (4): OnlineBackup, .isOn, Record, State

### Community 79 - "AchievementCategory"
Cohesion: 0.16
Nodes (12): AchievementCategory, collection, dedication, exploration, .icon, social, time, AchievementDefinition (+4 more)

### Community 81 - "GameDetailHeader"
Cohesion: 0.13
Nodes (12): AddToListSheet, .body, GameDetailHeader, .ratingLabel, .subtitle, ShotIndex, PlatformPicker, .band (+4 more)

### Community 82 - "AccountError"
Cohesion: 0.25
Nodes (8): AccountError, confirmEmail, .errorDescription, invalidUsername, message, noMailServer, notConfigured, usernameTaken

### Community 83 - "LegalPage"
Cohesion: 0.27
Nodes (9): LegalPage, .id, privacy, Section, .sections, terms, .title, LegalView (+1 more)

### Community 84 - "ShelfTip"
Cohesion: 0.16
Nodes (9): EnvironmentValues, ShelfTip, .image, .message, .title, SpinCaseTip, .image, .message (+1 more)

### Community 85 - "LinkPlatformSheet"
Cohesion: 0.23
Nodes (3): LinkPlatformSheet, .body, .playStationSignIn

### Community 86 - "ImportedGame"
Cohesion: 0.24
Nodes (5): ImportedGame, .completionPercentage, PlatformSyncResult, .isSuccess, .summary

### Community 87 - ".stickers"
Cohesion: 0.30
Nodes (6): .body, albumEntries(), StickerAlbumSection, .body, StickerAlbumView, .body

### Community 90 - "CodingKeys"
Cohesion: 0.14
Nodes (14): CodingKeys, comments, createdAt, expand, gameCoverURL, gameTitle, id, kind (+6 more)

### Community 92 - "YearInReviewView"
Cohesion: 0.20
Nodes (10): GoalNotches, .body, ProfileNavRow, .body, YearInReviewView, .years, YearStorySection, .body (+2 more)

### Community 93 - "LibraryView"
Cohesion: 0.13
Nodes (15): LibraryView, .activeFiltersCount, .availableGenres, .availablePlatforms, .availableYears, .filteredGames, .gameCountLabel, .shelfGames (+7 more)

### Community 94 - "Kind"
Cohesion: 0.20
Nodes (10): Kind, mac, mobile, pc, ps4, ps5, switch1, switch2 (+2 more)

### Community 95 - "String"
Cohesion: 0.18
Nodes (3): PSNLibrary, PSNUserProfileResponse, Avatar

### Community 97 - "NotificationsSettingsView"
Cohesion: 0.33
Nodes (4): NotificationsSettingsView, .body, .notificationStatusColor, .notificationStatusText

### Community 98 - "StarRow"
Cohesion: 0.12
Nodes (13): CompactGameCard, .body, GameCard, .body, StarRating, .body, .shown, .step (+5 more)

### Community 99 - "CurrentGameWidgetView"
Cohesion: 0.33
Nodes (4): CurrentGameWidgetView, .body, .emptyView, formatPlayTime()

### Community 100 - "BacklogPriority"
Cohesion: 0.13
Nodes (14): BacklogPriority, .color, high, .icon, low, medium, .sortOrder, urgent (+6 more)

### Community 101 - "GameStatus"
Cohesion: 0.22
Nodes (9): GameStatus, .color, completed, .icon, none, platinum, playing, shelved (+1 more)

### Community 105 - "RemoteLibraryGame"
Cohesion: 0.15
Nodes (6): LibrarySync, LibraryChange, RemoteLibraryGame, .asGame, .gameStatus, .id

### Community 106 - "AddPlaySessionView"
Cohesion: 0.24
Nodes (7): AddPlaySessionView, .body, .canSave, .gameHeader, GamePickerView, .body, .filteredGames

### Community 107 - "CodingKeys"
Cohesion: 0.25
Nodes (8): CodingKeys, avatarURL, bio, displayName, id, isPublic, steamId, username

### Community 108 - "ci.yml"
Cohesion: 0.20
Nodes (9): concurrency, cancel-in-progress, group, name, on, pull_request, push, branches (+1 more)

### Community 109 - "CodingKey"
Cohesion: 0.15
Nodes (12): CodingKeys, displayName, username, CodingKeys, user, CodingKeys, activityId, createdAt (+4 more)

### Community 110 - "XCTestCase"
Cohesion: 0.19
Nodes (7): RemoteImage, .body, RemoteCover, .body, RemoteGameSheet, .body, RemoteImageTests

### Community 111 - "iCloudSyncView"
Cohesion: 0.19
Nodes (9): iCloudSyncView, .body, SyncStatus, .color, error, .icon, idle, success (+1 more)

### Community 115 - "CodingKeys"
Cohesion: 0.50
Nodes (4): CodingKeys, accountId, earnedTrophies, trophyLevel

### Community 116 - "Kwestd"
Cohesion: 0.25
Nodes (7): Credits, Getting started, Kwestd, Project status, Project structure, Sending a build to TestFlight, What it does

### Community 118 - "ProfileSection"
Cohesion: 0.29
Nodes (7): ProfileSection, .icon, .id, lists, stickers, .title, year

### Community 120 - "BacklogPickWidgetView"
Cohesion: 0.67
Nodes (3): BacklogPickWidgetView, .body, .emptyView

### Community 121 - "steps"
Cohesion: 0.39
Nodes (9): steps, steps, steps, if, name, run, uses, working-directory (+1 more)

### Community 122 - "Foundation"
Cohesion: 0.15
Nodes (5): CryptoKit, Foundation, AppInfo, .version, Locale

### Community 125 - "PlayStationServiceError"
Cohesion: 0.20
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

### Community 134 - "ListDetailViewFromProfile"
Cohesion: 0.33
Nodes (6): ListDetailViewFromProfile, .body, .gamesInList, ListPreviewCard, .body, .body

### Community 141 - "5_reactions.js"
Cohesion: 0.38
Nodes (3): didNotBlockMe(), notBlocked(), visible()

### Community 143 - "AchievementProgressHeader"
Cohesion: 0.40
Nodes (3): AchievementProgressHeader, .body, .progress

### Community 144 - "PlankTop"
Cohesion: 0.40
Nodes (4): PlankTop, .body, ShelfPlank, .body

### Community 145 - "ViewStyle"
Cohesion: 0.33
Nodes (6): ViewStyle, grid, .icon, .label, list, shelf

### Community 147 - "PlaySession"
Cohesion: 0.11
Nodes (10): PlaySession, .gameCoverColor, ExportData, .sessionsForSelectedDate, .body, PlaySessionDetailView, .body, .game (+2 more)

### Community 148 - "AvatarKind"
Cohesion: 0.50
Nodes (4): AvatarKind, emoji, game, photo

### Community 149 - ".score"
Cohesion: 0.29
Nodes (4): DS, Colors, Radius, Spacing

### Community 150 - "with"
Cohesion: 0.50
Nodes (4): with, name, path, retention-days

### Community 152 - "Step"
Cohesion: 0.40
Nodes (5): Step, done, pick, status, welcome

## Knowledge Gaps
- **491 isolated node(s):** `Vision`, `.body`, `.body`, `.isLight`, `.relativeLuminance` (+486 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 836 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **36 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `GameStore` connect `GameStore` to `GoalType`, `ProfileView.swift`, `Game`, `.body`, `SocialService`, `DiaryView.swift`, `GameList`, `UserProfile`, `.body`, `GamingPlatform`, `.saveGames`, `.body`, `GameDetailView`, `.load`, `ImportedGame`, `FileStore`, `StatisticsView.swift`, `SharedDataProvider`, `Plan`, `RecommendationsView`, `GameStoreTests`, `Sticker`, `LinkedAccount`, `Game`, `SwiftUI`, `makeIsolatedStore`, `OnlineBackup`, `AchievementCategory`, `LinkPlatformSheet`, `ImportedGame`, `.stickers`, `FileStoreTests`, `.merge`, `LibraryView`, `RemoteLibraryGame`, `AddPlaySessionView`, `iCloudSyncView`, `BackupContent`, `Foundation`, `.refreshPlayStationGames`, `ListDetailViewFromProfile`, `PlaySession`?**
  _High betweenness centrality (0.156) - this node is a cross-community bridge._
- **Are the 38 inferred relationships involving `GameStore` (e.g. with `.body` and `.recentlyUnlocked`) actually correct?**
  _`GameStore` has 38 INFERRED edges - model-reasoned connections that need verification._
- **What connects `Vision`, `.body`, `.body` to the rest of the system?**
  _491 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `CachedAsyncImage` be split into smaller, more focused modules?**
  _Cohesion score 0.06606990622335891 - nodes in this community are weakly interconnected._
- **Why does `Game` connect `Game` to `CachedAsyncImage`, `.makeCase`, `GameStore`, `ShelfPosterLayout`, `.body`, `.body`, `SocialService`, `DiaryView.swift`, `OnboardingView`, `SleeveBack`, `ShelfViews.swift`, `GameShareCard`, `Codable`, `.saveGames`, `.earned`, `GameDetailView`, `StatisticsView.swift`, `MoodTag`, `StickerService`, `.distinct`, `LibrarySyncTests`, `BacklogPriority`, `GameStatus`, `RemoteLibraryGame`, `AddPlaySessionView`, `.refreshPlayStationGames`, `StarsTests`, `PlaySession`?**
  _High betweenness centrality (0.083) - this node is a cross-community bridge._
- **Are the 46 inferred relationships involving `Game` (e.g. with `.earned()` and `.push()`) actually correct?**
  _`Game` has 46 INFERRED edges - model-reasoned connections that need verification._
- **Should `.makeCase` be split into smaller, more focused modules?**
  _Cohesion score 0.05289193302891933 - nodes in this community are weakly interconnected._