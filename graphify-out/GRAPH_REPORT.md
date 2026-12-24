# Graph Report - Gameboxd  (2026-12-24)

## Corpus Check
- 129 files · ~109,761 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 23 file(s) not represented in the graph (top: .ttf 5, .plist 3, .xcstrings 3)

## Summary
- 2732 nodes · 6439 edges · 138 communities (107 shown, 31 thin omitted)
- Extraction: 89% EXTRACTED · 11% INFERRED · 0% AMBIGUOUS · INFERRED: 731 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `c7f05179`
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
- UUID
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
- AchievementsView.swift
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
- String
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
- SwiftUI
- Plan
- UIKit
- SteamService.swift
- StickerView
- GameStoreTests
- .signIn
- SecurityManager
- lib.js
- Sticker
- ComparisonSubRatingRow
- screenshots
- GameboxdWidget.swift
- Gameboxd
- ZoomableImage
- PlayStationService.swift
- Game
- CGFloat
- AboutSection
- SwiftUI
- .saveUserProfile
- makeIsolatedStore
- MoodTag
- .body
- OnlineBackup
- CustomTag
- StickerService
- GameDetailHeader
- AccountError
- LegalPage
- AchievementsView
- LinkPlatformSheet
- .body
- .stickers
- FileStoreTests
- .saveGameLists
- CodingKeys
- GameDifficulty
- AchievementCategory
- ProfileSection
- Kind
- String
- ReportReason
- NotificationsSettingsView
- StarRow
- CurrentGameWidgetView
- GameStatus
- GameboxdApp
- Section
- PSNTokenStore
- BackupContent
- BackendConfig
- CodingKeys
- CategoryFilterButton
- CodingKey
- BackendDecodingTests
- iCloudSyncView
- SocialService
- ShareSheet
- StudioBackdrop
- CodingKeys
- ExpandableText
- .init
- PlayStationService
- BacklogPickWidgetView
- PlayDetailsSection
- Foundation
- 4_half_stars.js
- screenshots-from-log.sh
- PlayStationServiceError
- PlaySessionAttributes
- .swiftlint.yml
- AppInfo.swift
- SteamServiceError
- CLAUDE.md
- start.sh
- Kwestd
- 5_reactions.js
- UsernameStatus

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
- `makeIsolatedStore()` --calls--> `FileStore`  [INFERRED]
  GameboxdTests/GameStoreTests.swift → Gameboxd/Services/FileStore.swift
- `.body` --calls--> `TogglePlaySessionIntent`  [INFERRED]
  GameboxdWidget/PlaySessionLiveActivity.swift → Gameboxd/Services/PlaySessionActivity.swift

## Import Cycles
- None detected.

## Communities (138 total, 31 thin omitted)

### Community 0 - "CachedAsyncImage"
Cohesion: 0.07
Nodes (18): CoreImage, CoreImage.CIFilterBuiltins, CachedAsyncImage, .body, ImageCache, UIColor, Color, metacriticColor() (+10 more)

### Community 1 - ".makeCase"
Cohesion: 0.05
Nodes (25): CoreMotion, TiltMotion, CaseMesh, ProfileStep, Stop, CaseSolid, .insertHeight, .panel (+17 more)

### Community 2 - "GameStore"
Cohesion: 0.06
Nodes (21): .lockedAchievements, .unlockedAchievements, GameStore, .achievementAlerts, StorageKeys, .averageRating, .backlog, .completedThisYear (+13 more)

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
Cohesion: 0.10
Nodes (10): Backend, ErrorAnswer, Field, Page, .token, BackendError, .errorDescription, TokenStore (+2 more)

### Community 7 - "ShelfPosterLayout"
Cohesion: 0.12
Nodes (10): ShelfPoster, .body, ShelfPosterLayout, Row, .games, ShelfPosterView, .body, .facts (+2 more)

### Community 8 - "ProfileView.swift"
Cohesion: 0.11
Nodes (20): GoalNotches, .body, MyListsSection, ProfileNameplate, .body, .hasBanner, .profile, ProfileNavigationSection (+12 more)

### Community 9 - "SpineFace"
Cohesion: 0.12
Nodes (13): .capHeight, .caseHeight, .spineCorner, .spineWidth, PlatformBand, BlankFront, .body, SpineFace (+5 more)

### Community 10 - "steps"
Cohesion: 0.06
Nodes (40): name, runs-on, steps, concurrency, cancel-in-progress, group, jobs, build-and-test (+32 more)

### Community 11 - "Game"
Cohesion: 0.13
Nodes (19): formatDuration(), Game, .artURL, .coverColor, .daysSinceStarted, .formattedPlayTime, .pegi, PlaySession (+11 more)

### Community 12 - "GameDetailSections.swift"
Cohesion: 0.23
Nodes (8): ReviewSection, SimilarGamesShelf, StatusStrip, .body, StickersSection, YourGameSection, .body, .isTimingThisGame

### Community 13 - "RemoteLibraryGame"
Cohesion: 0.06
Nodes (24): LibrarySync, LibraryChange, RemoteLibraryGame, .asGame, CodingKeys, completedAt, completion, coverURL (+16 more)

### Community 14 - "LibraryView"
Cohesion: 0.06
Nodes (37): EnvironmentValues, ShelfTip, .image, .message, .title, SpinCaseTip, .image, .message (+29 more)

### Community 15 - "IGDBService"
Cohesion: 0.14
Nodes (9): Empty, IGDBService, Character, Game, .isConfigured, SearchResult, Cover, StickerArt (+1 more)

### Community 16 - "UUID"
Cohesion: 0.13
Nodes (9): UUID, .serverId, Block, Follow, NewFollow, RecordId, SteamLinkResponse, .body (+1 more)

### Community 17 - "DiaryView.swift"
Cohesion: 0.06
Nodes (34): AddPlaySessionView, .body, .canSave, .gameHeader, CalendarDayCell, .body, .dayNumber, CustomCalendarView (+26 more)

### Community 18 - "View"
Cohesion: 0.15
Nodes (19): ComparisonCard, .body, ComparisonCover, ComparisonValueCell, .body, GameComparisonView, .body, .bothSelected (+11 more)

### Community 19 - "OnboardingView"
Cohesion: 0.11
Nodes (24): BigButton, .body, CaseFan, .body, Hint, .body, OnboardingView, .choices (+16 more)

### Community 20 - "RemoteProfile"
Cohesion: 0.09
Nodes (29): RemoteProfile, EmptyState, .body, BlockedPlayerNotice, .body, BlockedPlayersView, .body, UnblockButton (+21 more)

### Community 21 - "SleeveBack"
Cohesion: 0.13
Nodes (19): BackFeature, Barcode, .body, CaseSleeve, .body, PlaySticker, .body, .shows (+11 more)

### Community 22 - "GameList"
Cohesion: 0.11
Nodes (21): GameList, .color, AddGameToListView, .availableGames, .body, CreateListView, .body, .isEditing (+13 more)

### Community 23 - "ShelfViews.swift"
Cohesion: 0.11
Nodes (27): CaseCap, CaseCastShadow, .body, CaseContactShadow, .body, CaseFilm, .body, CaseInsert (+19 more)

### Community 24 - "BacklogPriority"
Cohesion: 0.05
Nodes (39): BacklogPriority, .color, high, .icon, .label, low, medium, .sortOrder (+31 more)

### Community 25 - "env"
Cohesion: 0.07
Nodes (26): description, required, env, ARCHIVE_PATH, EXPORT_PATH, KEYCHAIN, KEYCHAIN_PASSWORD, PROJECT (+18 more)

### Community 26 - "PlaySessionLiveActivity.swift"
Cohesion: 0.11
Nodes (12): ActivityKit, AppIntents, PlaySessionAttributes, PlaySessionControl, TogglePlaySessionIntent, LockScreenView, .body, PauseButton (+4 more)

### Community 27 - "UserProfile"
Cohesion: 0.09
Nodes (20): UserProfile, AvatarKind, emoji, game, photo, .themeColor, ExportData, EditProfileView (+12 more)

### Community 28 - "GameShareCard"
Cohesion: 0.27
Nodes (5): GameShareCard, .backgroundColor, .body, .textColor, ShareCardView

### Community 29 - "Typography"
Cohesion: 0.06
Nodes (38): CoreText, CardStyle, DS, Colors, Radius, Spacing, Typography, .body (+30 more)

### Community 30 - "AchievementsView.swift"
Cohesion: 0.23
Nodes (12): AchievementCard, .body, .color, achievementColor(), AchievementDetailSheet, .body, .color, .body (+4 more)

### Community 31 - "DemoShelf"
Cohesion: 0.24
Nodes (3): DemoFeedView, .body, DemoShelf

### Community 32 - "GamingPlatform"
Cohesion: 0.11
Nodes (20): GamingPlatform, .accentColor, .color, .description, .icon, .id, playstation, .setupInstructions (+12 more)

### Community 33 - "StickerMaker"
Cohesion: 0.19
Nodes (3): StickerMaker, Cutout, Print

### Community 34 - "CaseFront"
Cohesion: 0.12
Nodes (14): CaseFront, .insert, .panel, CaseOptics, CasePlastic, CaseSpec, PlatformBand.Kind, .isDVD (+6 more)

### Community 35 - "AccountService"
Cohesion: 0.23
Nodes (6): AccountService, AuthAnswer, Availability, .isSignedIn, MailStatus, .usernameHint

### Community 36 - "CodingKeys"
Cohesion: 0.11
Nodes (19): CodingKeys, backgroundImage, backgroundImageAdditional, descriptionRaw, developers, esrbRating, genres, id (+11 more)

### Community 37 - "AuthView"
Cohesion: 0.18
Nodes (10): AuthSecureField, .body, AuthTextField, .body, AuthView, AlertContent, .body, .normalizedUsername (+2 more)

### Community 38 - "RAWGService"
Cohesion: 0.16
Nodes (7): Shelf, newReleases, topRated, trending, upcoming, RAWGService, .hasValidAPIKey

### Community 39 - "Codable"
Cohesion: 0.28
Nodes (16): Combine, RAWGConfig, .apiKey, RAWGDeveloper, RAWGEsrbRating, RAWGGame, RAWGGameDetail, RAWGGameResponse (+8 more)

### Community 40 - "RemoteComment"
Cohesion: 0.24
Nodes (7): RemoteComment, .author, CommentsView, .body, .composer, .isMyActivity, .shown

### Community 41 - "Decodable"
Cohesion: 0.29
Nodes (5): IGDBCatalog, Entry, Company, Cover, Named

### Community 42 - "String"
Cohesion: 0.15
Nodes (15): NewActivity, RemoteActivity, Author, CodingKeys, displayName, username, Expand, Kind (+7 more)

### Community 44 - "CodingKeys"
Cohesion: 0.10
Nodes (20): CodingKeys, backgroundImage, description, descriptionRaw, developers, esrbRating, genres, id (+12 more)

### Community 45 - ".body"
Cohesion: 0.05
Nodes (26): DiscoverCache, APIKeyWarningView, .body, BacklogSuggestion, DiscoverView, .body, EndcapFeature, StoreShelf (+18 more)

### Community 46 - "GameDetailView"
Cohesion: 0.20
Nodes (10): FaceOutCase, .body, .body, .shelf, .body, GameDetailView, .hasUnsavedChanges, .isInLibrary (+2 more)

### Community 47 - "ModerationMenu"
Cohesion: 0.16
Nodes (10): ReportKind, activity, comment, player, CommentRow, .body, ModerationMenu, .body (+2 more)

### Community 48 - "ImportedGame"
Cohesion: 0.14
Nodes (15): AuthenticationServices, ImportedGame, .completionPercentage, AddAllImportedButton, .body, AllImportedGamesView, .body, .filteredGames (+7 more)

### Community 50 - "StatisticsView.swift"
Cohesion: 0.07
Nodes (39): Charts, AdditionalStatsView, .body, .completionRate, ChartContainer, .body, .chartTitle, ChartTypeButton (+31 more)

### Community 51 - "YearlyGoalWidgetView"
Cohesion: 0.17
Nodes (12): BacklogPickWidget, .body, CurrentGameWidget, .body, GameboxdWidgets, .body, YearlyGoalWidget, .body (+4 more)

### Community 52 - "SharedDataProvider"
Cohesion: 0.23
Nodes (5): SharedDataProvider, Keys, Snapshot, WidgetGame, WidgetKit

### Community 54 - "SwiftUI"
Cohesion: 0.16
Nodes (10): AboutView, .body, AppIconPickerView, .body, DataInfoRow, .body, SettingsRow, .body (+2 more)

### Community 55 - "Plan"
Cohesion: 0.09
Nodes (10): SteamSessionSuggestion, SteamSync, SteamSyncRules, Plan, SteamAchievementsSection, .body, SteamSuggestionsBanner, .body (+2 more)

### Community 57 - "SteamService.swift"
Cohesion: 0.14
Nodes (21): SteamAchievement, SteamAchievementInfo, SteamConfig, .isConfigured, SteamGame, .coverURL, .headerURL, .lastPlayedDate (+13 more)

### Community 58 - "StickerView"
Cohesion: 0.15
Nodes (9): CopiedBadge, .body, copyPNG(), HoloSheen, LockedStickerSlot, .body, StickerView, .art (+1 more)

### Community 60 - ".signIn"
Cohesion: 0.17
Nodes (3): NoRedirects, PlayStationConfig, .signInURL

### Community 61 - "SecurityManager"
Cohesion: 0.21
Nodes (4): SecurityManager, .isFormValid, SecurityManagerTests, Under the hood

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

### Community 68 - "ZoomableImage"
Cohesion: 0.26
Nodes (6): ScreenshotStrip, .body, ScreenshotViewer, .body, ZoomableImage, .body

### Community 69 - "PlayStationService.swift"
Cohesion: 0.24
Nodes (11): PSNGameListResponse, PSNGameTitle, PSNPlayedTitle, Concept, PSNPlayedTitlesResponse, PSNTrophyCounts, .total, PSNTrophyListResponse (+3 more)

### Community 70 - "Game"
Cohesion: 0.13
Nodes (5): completion, .games, ShowcasePicker, .body, .candidates

### Community 71 - "CGFloat"
Cohesion: 0.07
Nodes (36): CaseHeader, .body, FrontPrint, PEGIBadge, .body, .color, PrintGrain, SpineFont (+28 more)

### Community 72 - "AboutSection"
Cohesion: 0.22
Nodes (10): AboutSection, .body, .dash, .developer, .release, DetailSectionTitle, .body, GameJournalSection (+2 more)

### Community 75 - "makeIsolatedStore"
Cohesion: 0.13
Nodes (3): AccountSpacesTests, makeIsolatedStore(), PSNLibraryTests

### Community 76 - "MoodTag"
Cohesion: 0.15
Nodes (13): MoodTag, addictive, beautiful, challenging, .color, emotional, fun, .icon (+5 more)

### Community 77 - ".body"
Cohesion: 0.29
Nodes (6): AchievementToast, .body, ContentView, .body, Achievement, .progressPercentage

### Community 78 - "OnlineBackup"
Cohesion: 0.22
Nodes (4): OnlineBackup, .isOn, Record, State

### Community 79 - "CustomTag"
Cohesion: 0.27
Nodes (5): AchievementDefinition, AchievementDefinitions, CustomTag, .color, GameNotification

### Community 81 - "GameDetailHeader"
Cohesion: 0.14
Nodes (12): AddToListSheet, .body, GameDetailHeader, .ratingLabel, .subtitle, PlatformPicker, .band, .body (+4 more)

### Community 82 - "AccountError"
Cohesion: 0.22
Nodes (8): AccountError, confirmEmail, .errorDescription, invalidUsername, message, noMailServer, notConfigured, usernameTaken

### Community 83 - "LegalPage"
Cohesion: 0.27
Nodes (9): LegalPage, .id, privacy, Section, .sections, terms, .title, LegalView (+1 more)

### Community 84 - "AchievementsView"
Cohesion: 0.22
Nodes (7): AchievementProgressHeader, .body, .progress, AchievementsView, .filteredAchievements, .recentlyUnlocked, .unlockedCount

### Community 85 - "LinkPlatformSheet"
Cohesion: 0.17
Nodes (4): .body, LinkPlatformSheet, .body, .playStationSignIn

### Community 87 - ".stickers"
Cohesion: 0.30
Nodes (6): .body, albumEntries(), StickerAlbumSection, .body, StickerAlbumView, .body

### Community 88 - "FileStoreTests"
Cohesion: 0.13
Nodes (3): GameboxdApp, .body, FileStoreTests

### Community 90 - "CodingKeys"
Cohesion: 0.14
Nodes (14): CodingKeys, comments, createdAt, expand, gameCoverURL, gameTitle, id, kind (+6 more)

### Community 91 - "GameDifficulty"
Cohesion: 0.17
Nodes (8): GameDifficulty, custom, easy, hard, normal, veryHard, AppLocaleTests, .isFrench

### Community 92 - "AchievementCategory"
Cohesion: 0.29
Nodes (7): AchievementCategory, collection, dedication, exploration, .icon, social, time

### Community 93 - "ProfileSection"
Cohesion: 0.29
Nodes (7): ProfileSection, .icon, .id, lists, stickers, .title, year

### Community 94 - "Kind"
Cohesion: 0.20
Nodes (10): Kind, mac, mobile, pc, ps4, ps5, switch1, switch2 (+2 more)

### Community 95 - "String"
Cohesion: 0.23
Nodes (3): PSNLibrary, PSNUserProfileResponse, Avatar

### Community 96 - "ReportReason"
Cohesion: 0.29
Nodes (7): ReportReason, harassment, hate, .label, other, sexual, spam

### Community 97 - "NotificationsSettingsView"
Cohesion: 0.33
Nodes (4): NotificationsSettingsView, .body, .notificationStatusColor, .notificationStatusText

### Community 98 - "StarRow"
Cohesion: 0.07
Nodes (21): RemoteImage, CompactGameCard, .body, GameCard, .body, StarRating, .body, .shown (+13 more)

### Community 99 - "CurrentGameWidgetView"
Cohesion: 0.33
Nodes (4): CurrentGameWidgetView, .body, .emptyView, formatPlayTime()

### Community 101 - "GameStatus"
Cohesion: 0.20
Nodes (10): GameStatus, .color, completed, .icon, none, platinum, playing, shelved (+2 more)

### Community 103 - "Section"
Cohesion: 0.20
Nodes (9): PressableCardStyle, ShelfLibrary, .body, Section, .sections, ShelfLight, .body, ShelfWall (+1 more)

### Community 105 - "BackupContent"
Cohesion: 0.27
Nodes (3): CryptoKit, BackupContent, OnlineBackupTests

### Community 106 - "BackendConfig"
Cohesion: 0.40
Nodes (3): BackendConfig, .isConfigured, .url

### Community 107 - "CodingKeys"
Cohesion: 0.25
Nodes (8): CodingKeys, avatarURL, bio, displayName, id, isPublic, steamId, username

### Community 109 - "CodingKey"
Cohesion: 0.20
Nodes (9): CodingKeys, user, CodingKeys, activityId, createdAt, expand, id, text (+1 more)

### Community 111 - "iCloudSyncView"
Cohesion: 0.19
Nodes (9): iCloudSyncView, .body, SyncStatus, .color, error, .icon, idle, success (+1 more)

### Community 112 - "SocialService"
Cohesion: 0.17
Nodes (7): Reactions, SocialService, .hasLegacyPrivateChoice, .isSharing, .myId, .isBlocked, ReactionsTests

### Community 115 - "CodingKeys"
Cohesion: 0.50
Nodes (4): CodingKeys, accountId, earnedTrophies, trophyLevel

### Community 116 - "ExpandableText"
Cohesion: 0.50
Nodes (3): ExpandableText, .body, .isTruncated

### Community 118 - "PlayStationService"
Cohesion: 0.24
Nodes (3): PlayStationService, TokenResponse, PSNProfileResponse

### Community 120 - "BacklogPickWidgetView"
Cohesion: 0.67
Nodes (3): BacklogPickWidgetView, .body, .emptyView

### Community 125 - "PlayStationServiceError"
Cohesion: 0.20
Nodes (9): PlayStationServiceError, decodingError, .errorDescription, invalidNPSSO, networkError, notSignedIn, rateLimited, signInFailed (+1 more)

### Community 127 - ".swiftlint.yml"
Cohesion: 0.40
Nodes (4): disabled_rules, excluded, included, opt_in_rules

### Community 130 - "SteamServiceError"
Cohesion: 0.22
Nodes (9): SteamServiceError, decodingError, .errorDescription, invalidSteamId, networkError, noGamesFound, notConfigured, profilePrivate (+1 more)

### Community 140 - "Kwestd"
Cohesion: 0.29
Nodes (6): Credits, Getting started, Kwestd, Project status, Project structure, What it does

### Community 141 - "5_reactions.js"
Cohesion: 0.38
Nodes (3): didNotBlockMe(), notBlocked(), visible()

### Community 143 - "UsernameStatus"
Cohesion: 0.40
Nodes (5): UsernameStatus, available, checking, taken, unknown

## Knowledge Gaps
- **490 isolated node(s):** `.body`, `id`, `username`, `bio`, `displayName` (+485 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 828 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **31 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `GameStore` connect `GameStore` to `GoalType`, `ProfileView.swift`, `Game`, `RemoteLibraryGame`, `LibraryView`, `UUID`, `DiaryView.swift`, `GameList`, `UserProfile`, `GamingPlatform`, `.body`, `GameDetailView`, `ImportedGame`, `FileStore`, `StatisticsView.swift`, `SharedDataProvider`, `.load`, `Plan`, `GameStoreTests`, `Sticker`, `Game`, `SwiftUI`, `.saveUserProfile`, `makeIsolatedStore`, `.body`, `OnlineBackup`, `CustomTag`, `AchievementsView`, `LinkPlatformSheet`, `.body`, `.stickers`, `FileStoreTests`, `.saveGameLists`, `BackupContent`, `iCloudSyncView`?**
  _High betweenness centrality (0.126) - this node is a cross-community bridge._
- **Are the 38 inferred relationships involving `GameStore` (e.g. with `.body` and `.recentlyUnlocked`) actually correct?**
  _`GameStore` has 38 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.body`, `id`, `username` to the rest of the system?**
  _490 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `CachedAsyncImage` be split into smaller, more focused modules?**
  _Cohesion score 0.06572769953051644 - nodes in this community are weakly interconnected._
- **Why does `SwiftUI` connect `SwiftUI` to `CachedAsyncImage`, `.makeCase`, `GoalType`, `TimerManager`, `UsernameSetupView`, `ShelfPosterLayout`, `ProfileView.swift`, `Game`, `GameDetailSections.swift`, `RemoteLibraryGame`, `LibraryView`, `DiaryView.swift`, `View`, `OnboardingView`, `RemoteProfile`, `SleeveBack`, `GameList`, `ShelfViews.swift`, `PlaySessionLiveActivity.swift`, `UserProfile`, `GameShareCard`, `Typography`, `AchievementsView.swift`, `DemoShelf`, `GamingPlatform`, `CaseFront`, `AuthView`, `Codable`, `.body`, `ImportedGame`, `StatisticsView.swift`, `SwiftUI`, `Plan`, `StickerView`, `GameboxdWidget.swift`, `Gameboxd`, `CGFloat`, `.body`, `CustomTag`, `GameDetailHeader`, `LegalPage`, `.stickers`, `StarRow`?**
  _High betweenness centrality (0.089) - this node is a cross-community bridge._
- **Are the 46 inferred relationships involving `Game` (e.g. with `.earned()` and `.push()`) actually correct?**
  _`Game` has 46 INFERRED edges - model-reasoned connections that need verification._
- **Should `.makeCase` be split into smaller, more focused modules?**
  _Cohesion score 0.05289193302891933 - nodes in this community are weakly interconnected._