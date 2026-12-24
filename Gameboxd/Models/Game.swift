//
//  Game.swift
//  Gameboxd
//
//  Enhanced Game model with full tracking support
//

import SwiftUI

/// Same in both languages: "45 min", "5 h", "1 h 30".
func formatDuration(minutes: Int) -> String {
    let hours = minutes / 60, mins = minutes % 60
    if hours == 0 { return "\(mins) min" }
    return mins == 0 ? "\(hours) h" : "\(hours) h \(String(format: "%02d", mins))"
}

// MARK: - Game Status
enum GameStatus: String, CaseIterable, Codable, LocalizedLabel {
    case none = "Non suivi"
    case wantToPlay = "À jouer"
    case playing = "En cours"
    case completed = "Terminé"
    case shelved = "Abandonné"
    case platinum = "Platiné"
    
    var color: Color {
        switch self {
        case .wantToPlay: return DS.Colors.warning       // jaune backlog
        case .playing: return DS.Colors.success          // vert
        case .completed: return Color(hex: "5B7CFA")     // bleu
        case .shelved: return Color(hex: "8A929C")       // gris
        case .platinum: return Color(hex: "C79BFF")     // lilas
        case .none: return .textTertiary
        }
    }
    
    var icon: String {
        switch self {
        case .wantToPlay: return "bookmark.fill"
        case .playing: return "gamecontroller.fill"
        case .completed: return "checkmark.circle.fill"
        case .shelved: return "archivebox.fill"
        case .platinum: return "trophy.fill"
        case .none: return "circle"
        }
    }
}

// MARK: - Backlog Priority
typealias GamePriority = BacklogPriority

enum BacklogPriority: String, CaseIterable, Codable, LocalizedLabel {
    case low = "Faible"
    case medium = "Moyenne"
    case high = "Haute"
    case urgent = "Urgent"

    /// "Moyenne" is also the average rating's label, which English words differently.
    var label: String {
        self == .medium ? String(localized: "priority.medium", defaultValue: "Moyenne") : String(localized: String.LocalizationValue(rawValue))
    }
    
    var color: Color {
        switch self {
        case .low: return .gray
        case .medium: return .blue
        case .high: return .orange
        case .urgent: return .red
        }
    }
    
    var icon: String {
        switch self {
        case .low: return "arrow.down.circle"
        case .medium: return "minus.circle"
        case .high: return "arrow.up.circle"
        case .urgent: return "exclamationmark.circle"
        }
    }
    
    var sortOrder: Int {
        switch self {
        case .urgent: return 0
        case .high: return 1
        case .medium: return 2
        case .low: return 3
        }
    }
}

// MARK: - Difficulty
enum GameDifficulty: String, CaseIterable, Codable, LocalizedLabel {
    case easy = "Facile"
    case normal = "Normal"
    case hard = "Difficile"
    case veryHard = "Très difficile"
    case custom = "Personnalisé"
}

// MARK: - Mood Tags
enum MoodTag: String, CaseIterable, Codable, LocalizedLabel {
    case relaxing = "Relaxant"
    case challenging = "Challengeant"
    case emotional = "Émouvant"
    case fun = "Fun"
    case scary = "Effrayant"
    case addictive = "Addictif"
    case beautiful = "Magnifique"
    case mindless = "Détente"
    case stressful = "Stressant"
    case nostalgic = "Nostalgique"
    
    var icon: String {
        switch self {
        case .relaxing: return "leaf.fill"
        case .challenging: return "flame.fill"
        case .emotional: return "heart.fill"
        case .fun: return "face.smiling.fill"
        case .scary: return "eye.fill"
        case .addictive: return "bolt.fill"
        case .beautiful: return "sparkles"
        case .mindless: return "brain.head.profile"
        case .stressful: return "exclamationmark.triangle.fill"
        case .nostalgic: return "clock.arrow.circlepath"
        }
    }
    
    var color: Color {
        switch self {
        case .relaxing: return .green
        case .challenging: return .orange
        case .emotional: return .pink
        case .fun: return .yellow
        case .scary: return .purple
        case .addictive: return .red
        case .beautiful: return .cyan
        case .mindless: return .mint
        case .stressful: return .red
        case .nostalgic: return .brown
        }
    }
}

// MARK: - Sub Ratings
struct SubRatings: Codable, Hashable {
    var story: Int = 0      // 0-5
    var gameplay: Int = 0   // 0-5
    var graphics: Int = 0   // 0-5
    var sound: Int = 0      // 0-5
    
    var average: Double {
        let ratings = [story, gameplay, graphics, sound].filter { $0 > 0 }
        guard !ratings.isEmpty else { return 0 }
        return Double(ratings.reduce(0, +)) / Double(ratings.count)
    }
}

// MARK: - Game Model
struct Game: Identifiable, Hashable, Codable {
    var id: UUID
    let title: String
    var developer: String
    /// The platform *you* play it on (chosen on the game page), not just RAWG's first one.
    var platform: String
    let releaseYear: String
    /// Full release date as RAWG gives it ("2026-11-12"), when known.
    var releaseDate: String?
    /// ESRB rating slug from RAWG ("mature"). nil = not looked up yet, "" = unrated.
    var ageRating: String?
    var coverImageURL: String?
    /// Official portrait box art (IGDB). nil = not looked up yet, "" = looked up, none found.
    var boxArtURL: String?
    let coverColorHex: String
    var rating: Double // 0 (not rated) to 5, by half stars
    var subRatings: SubRatings
    var status: GameStatus
    var review: String
    var isSpoiler: Bool
    var playTime: String
    var playTimeMinutes: Int
    var completionPercentage: Int // 0-100
    var difficulty: GameDifficulty?
    var moodTags: [MoodTag]
    var priority: BacklogPriority
    var isFavorite: Bool
    var startedDate: Date?
    var completedDate: Date?
    var rawgId: Int?
    /// The game's Steam app id: set when imported from Steam, else found via RAWG.
    /// Lets stickers use Steam's key art and store screenshots.
    var steamAppId: Int? = nil
    var genres: [String]
    var metacriticScore: Int?
    var estimatedPlaytime: Int? // in hours from RAWG
    var description: String?
    var screenshotURLs: [String]
    var playthroughCount: Int
    var notes: String
    
    /// The PEGI age printed on European cases, from the ESRB rating RAWG gives.
    var pegi: Int? {
        switch ageRating {
        case "everyone": return 3
        case "everyone-10-plus": return 7
        case "teen": return 12
        case "mature", "adults-only": return 18
        default: return nil
        }
    }

    /// The picture to show for this game: the portrait box art when we have it,
    /// else RAWG's landscape image.
    var artURL: URL? {
        if let boxArtURL, !boxArtURL.isEmpty, let url = URL(string: boxArtURL) { return url }
        return coverImageURL.flatMap(URL.init(string:))
    }

    // Computed property pour la couleur
    var coverColor: Color {
        Color(hex: coverColorHex)
    }
    
    // Initialiseur complet
    init(
        id: UUID = UUID(),
        title: String,
        developer: String,
        platform: String,
        releaseYear: String,
        releaseDate: String? = nil,
        ageRating: String? = nil,
        coverImageURL: String? = nil,
        boxArtURL: String? = nil,
        coverColor: Color,
        rating: Double = 0,
        subRatings: SubRatings = SubRatings(),
        status: GameStatus = .none,
        review: String = "",
        isSpoiler: Bool = false,
        playTime: String = "",
        playTimeMinutes: Int = 0,
        completionPercentage: Int = 0,
        difficulty: GameDifficulty? = nil,
        moodTags: [MoodTag] = [],
        priority: BacklogPriority = .medium,
        isFavorite: Bool = false,
        startedDate: Date? = nil,
        completedDate: Date? = nil,
        rawgId: Int? = nil,
        genres: [String] = [],
        metacriticScore: Int? = nil,
        estimatedPlaytime: Int? = nil,
        description: String? = nil,
        screenshotURLs: [String] = [],
        playthroughCount: Int = 1,
        notes: String = ""
    ) {
        self.id = id
        self.title = title
        self.developer = developer
        self.platform = platform
        self.releaseYear = releaseYear
        self.releaseDate = releaseDate
        self.ageRating = ageRating
        self.coverImageURL = coverImageURL
        self.boxArtURL = boxArtURL
        self.coverColorHex = coverColor.toHex()
        self.rating = rating
        self.subRatings = subRatings
        self.status = status
        self.review = review
        self.isSpoiler = isSpoiler
        self.playTime = playTime
        self.playTimeMinutes = playTimeMinutes
        self.completionPercentage = completionPercentage
        self.difficulty = difficulty
        self.moodTags = moodTags
        self.priority = priority
        self.isFavorite = isFavorite
        self.startedDate = startedDate
        self.completedDate = completedDate
        self.rawgId = rawgId
        self.genres = genres
        self.metacriticScore = metacriticScore
        self.estimatedPlaytime = estimatedPlaytime
        self.description = description
        self.screenshotURLs = screenshotURLs
        self.playthroughCount = playthroughCount
        self.notes = notes
    }

    // Tolerant decoding: a field added later, or an enum case renamed, must not
    // make the whole saved library fail to load. Only id and title are required.
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(UUID.self, forKey: .id)
        title = try c.decode(String.self, forKey: .title)
        developer = try c.decodeIfPresent(String.self, forKey: .developer) ?? ""
        platform = try c.decodeIfPresent(String.self, forKey: .platform) ?? ""
        releaseYear = try c.decodeIfPresent(String.self, forKey: .releaseYear) ?? ""
        releaseDate = try c.decodeIfPresent(String.self, forKey: .releaseDate)
        ageRating = try c.decodeIfPresent(String.self, forKey: .ageRating)
        coverImageURL = try c.decodeIfPresent(String.self, forKey: .coverImageURL)
        boxArtURL = try c.decodeIfPresent(String.self, forKey: .boxArtURL)
        coverColorHex = try c.decodeIfPresent(String.self, forKey: .coverColorHex) ?? "808080"
        rating = try c.decodeIfPresent(Double.self, forKey: .rating) ?? 0
        subRatings = (try? c.decodeIfPresent(SubRatings.self, forKey: .subRatings)) ?? SubRatings()
        status = (try? c.decodeIfPresent(GameStatus.self, forKey: .status)) ?? .wantToPlay
        review = try c.decodeIfPresent(String.self, forKey: .review) ?? ""
        isSpoiler = try c.decodeIfPresent(Bool.self, forKey: .isSpoiler) ?? false
        playTime = try c.decodeIfPresent(String.self, forKey: .playTime) ?? ""
        playTimeMinutes = try c.decodeIfPresent(Int.self, forKey: .playTimeMinutes) ?? 0
        completionPercentage = try c.decodeIfPresent(Int.self, forKey: .completionPercentage) ?? 0
        difficulty = try? c.decodeIfPresent(GameDifficulty.self, forKey: .difficulty)
        moodTags = ((try? c.decodeIfPresent([String].self, forKey: .moodTags)) ?? []).compactMap(MoodTag.init(rawValue:))
        priority = (try? c.decodeIfPresent(BacklogPriority.self, forKey: .priority)) ?? .medium
        isFavorite = try c.decodeIfPresent(Bool.self, forKey: .isFavorite) ?? false
        startedDate = try c.decodeIfPresent(Date.self, forKey: .startedDate)
        completedDate = try c.decodeIfPresent(Date.self, forKey: .completedDate)
        rawgId = try c.decodeIfPresent(Int.self, forKey: .rawgId)
        steamAppId = try c.decodeIfPresent(Int.self, forKey: .steamAppId)
        genres = try c.decodeIfPresent([String].self, forKey: .genres) ?? []
        metacriticScore = try c.decodeIfPresent(Int.self, forKey: .metacriticScore)
        estimatedPlaytime = try c.decodeIfPresent(Int.self, forKey: .estimatedPlaytime)
        description = try c.decodeIfPresent(String.self, forKey: .description)
        screenshotURLs = try c.decodeIfPresent([String].self, forKey: .screenshotURLs) ?? []
        playthroughCount = try c.decodeIfPresent(Int.self, forKey: .playthroughCount) ?? 1
        notes = try c.decodeIfPresent(String.self, forKey: .notes) ?? ""
    }

    // Formatted play time
    var formattedPlayTime: String {
        playTimeMinutes > 0 ? formatDuration(minutes: playTimeMinutes) : (playTime.isEmpty ? "—" : playTime)
    }
    
    // Days since started
    var daysSinceStarted: Int? {
        guard let start = startedDate else { return nil }
        return Calendar.current.dateComponents([.day], from: start, to: Date()).day
    }
}

// MARK: - Play Session (Diary Entry)
struct PlaySession: Identifiable, Codable, Hashable {
    let id: UUID
    let gameId: UUID
    let gameTitle: String
    let gameCoverURL: String?
    let gameCoverColorHex: String
    let date: Date
    var duration: Int // minutes
    var rating: Double? // optional rating for this session
    var notes: String
    var isSpoiler: Bool
    var mood: MoodTag?
    
    init(
        id: UUID = UUID(),
        gameId: UUID,
        gameTitle: String,
        gameCoverURL: String? = nil,
        gameCoverColor: Color = .gray,
        date: Date = Date(),
        duration: Int = 0,
        rating: Double? = nil,
        notes: String = "",
        isSpoiler: Bool = false,
        mood: MoodTag? = nil
    ) {
        self.id = id
        self.gameId = gameId
        self.gameTitle = gameTitle
        self.gameCoverURL = gameCoverURL
        self.gameCoverColorHex = gameCoverColor.toHex()
        self.date = date
        self.duration = duration
        self.rating = rating
        self.notes = notes
        self.isSpoiler = isSpoiler
        self.mood = mood
    }
    
    var gameCoverColor: Color {
        Color(hex: gameCoverColorHex)
    }
    
    var formattedDuration: String {
        formatDuration(minutes: duration)
    }
}

// MARK: - Game List (Collection)
struct GameList: Identifiable, Codable, Hashable {
    let id: UUID
    var name: String
    var description: String
    var iconName: String
    var colorHex: String
    var gameIds: [UUID]
    var isDefault: Bool
    var createdDate: Date
    var updatedDate: Date
    
    init(
        id: UUID = UUID(),
        name: String,
        description: String = "",
        iconName: String = "list.bullet",
        color: Color = .blue,
        gameIds: [UUID] = [],
        isDefault: Bool = false,
        createdDate: Date = Date(),
        updatedDate: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.description = description
        self.iconName = iconName
        self.colorHex = color.toHex()
        self.gameIds = gameIds
        self.isDefault = isDefault
        self.createdDate = createdDate
        self.updatedDate = updatedDate
    }
    
    var color: Color {
        Color(hex: colorHex)
    }
}

// MARK: - User Profile
struct UserProfile: Codable {
    var username: String
    var bio: String
    var avatarEmoji: String
    var favoriteGameIds: [UUID] // Max 4
    var yearlyGoal: Int // Number of games to complete
    var joinedDate: Date
    var preferredPlatforms: [String]
    
    // Social Auth fields
    var email: String
    var authProvider: String       // "email", "apple", "google"
    var authProviderUserId: String // Provider-specific unique user ID
    var avatarURL: String?         // Profile picture URL (Google, etc.)
    var needsUsernameSetup: Bool   // Show username setup after first social login

    // Personalisation
    var themeHex: String?               // Profile colour; nil keeps the app's coral
    var avatarKind: AvatarKind
    var avatarGameId: UUID?             // Game whose cover is the avatar
    var bannerGameId: UUID?             // Game whose art fills the top of the profile
    var hiddenSections: [ProfileSection]

    enum AvatarKind: String, Codable { case emoji, photo, game }

    /// Profile sections the player can hide. The nameplate and the showcase always show.
    enum ProfileSection: String, Codable, CaseIterable, Identifiable {
        case year, stickers, lists
        var id: Self { self }
        var title: String {
            switch self {
            case .year: String(localized: "Mon année")
            case .stickers: String(localized: "Album d'autocollants")
            case .lists: String(localized: "Mes listes")
            }
        }
        var icon: String {
            switch self {
            case .year: "calendar"
            case .stickers: "seal.fill"
            case .lists: "list.bullet.rectangle"
            }
        }
    }

    /// Until the player picks a pseudo.
    static let defaultUsername = "Gamer"

    /// Colours the player can give their profile, coral first.
    static let themePalette = ["F2553C", "FF9F0A", "FFD60A", "30D158", "64D2FF", "0A84FF", "BF5AF2", "FF375F"]

    static func themeName(_ hex: String) -> String {
        let names = [String(localized: "Corail"), String(localized: "Orange"), String(localized: "Or"), String(localized: "Vert"), String(localized: "Ciel"), String(localized: "Bleu"), String(localized: "Violet"), String(localized: "Rose")]
        return themePalette.firstIndex(of: hex).map { names[$0] } ?? String(localized: "Couleur")
    }

    var themeColor: Color { themeHex.map(Color.init(hex:)) ?? .gbCoral }
    
    init(
        username: String = UserProfile.defaultUsername,
        bio: String = "",
        avatarEmoji: String = "🎮",
        favoriteGameIds: [UUID] = [],
        yearlyGoal: Int = 12,
        joinedDate: Date = Date(),
        preferredPlatforms: [String] = [],
        email: String = "",
        authProvider: String = "email",
        authProviderUserId: String = "",
        avatarURL: String? = nil,
        needsUsernameSetup: Bool = false,
        themeHex: String? = nil,
        avatarKind: AvatarKind? = nil,
        avatarGameId: UUID? = nil,
        bannerGameId: UUID? = nil,
        hiddenSections: [ProfileSection] = []
    ) {
        self.username = username
        self.bio = bio
        self.avatarEmoji = avatarEmoji
        self.favoriteGameIds = favoriteGameIds
        self.yearlyGoal = yearlyGoal
        self.joinedDate = joinedDate
        self.preferredPlatforms = preferredPlatforms
        self.email = email
        self.authProvider = authProvider
        self.authProviderUserId = authProviderUserId
        self.avatarURL = avatarURL
        self.needsUsernameSetup = needsUsernameSetup
        self.themeHex = themeHex
        self.avatarKind = avatarKind ?? (avatarURL == nil ? .emoji : .photo)
        self.avatarGameId = avatarGameId
        self.bannerGameId = bannerGameId
        self.hiddenSections = hiddenSections
    }
    
    // Custom Decodable init so existing persisted profiles (without new fields) still load
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        username = try container.decode(String.self, forKey: .username)
        bio = try container.decode(String.self, forKey: .bio)
        avatarEmoji = try container.decode(String.self, forKey: .avatarEmoji)
        favoriteGameIds = try container.decode([UUID].self, forKey: .favoriteGameIds)
        yearlyGoal = try container.decode(Int.self, forKey: .yearlyGoal)
        joinedDate = try container.decode(Date.self, forKey: .joinedDate)
        preferredPlatforms = try container.decode([String].self, forKey: .preferredPlatforms)
        email = try container.decodeIfPresent(String.self, forKey: .email) ?? ""
        authProvider = try container.decodeIfPresent(String.self, forKey: .authProvider) ?? "email"
        authProviderUserId = try container.decodeIfPresent(String.self, forKey: .authProviderUserId) ?? ""
        avatarURL = try container.decodeIfPresent(String.self, forKey: .avatarURL)
        needsUsernameSetup = try container.decodeIfPresent(Bool.self, forKey: .needsUsernameSetup) ?? false
        themeHex = try container.decodeIfPresent(String.self, forKey: .themeHex)
        avatarKind = (try? container.decodeIfPresent(AvatarKind.self, forKey: .avatarKind)) ?? (avatarURL == nil ? .emoji : .photo)
        avatarGameId = try container.decodeIfPresent(UUID.self, forKey: .avatarGameId)
        bannerGameId = try container.decodeIfPresent(UUID.self, forKey: .bannerGameId)
        hiddenSections = ((try? container.decodeIfPresent([String].self, forKey: .hiddenSections)) ?? [])
            .compactMap(ProfileSection.init(rawValue:))
    }
}

// MARK: - Year Stats
struct YearStats {
    let year: Int
    let gamesPlayed: Int
    let gamesCompleted: Int
    let totalPlayTime: Int // minutes
    let averageRating: Double
    let topGenres: [(String, Int)]
    let topPlatforms: [(String, Int)]
    let favoriteGame: Game?
    let mostPlayedGame: Game?
}
