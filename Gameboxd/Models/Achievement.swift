//
//  Achievement.swift
//  Gameboxd
//
//  Achievement and CustomTag model definitions.
//

import SwiftUI

// MARK: - Achievement

struct Achievement: Identifiable, Codable, Hashable {
    var id: String
    var title: String
    var description: String
    var icon: String
    var category: AchievementCategory
    var requirement: Int
    var currentProgress: Int
    var isUnlocked: Bool
    var unlockedDate: Date?

    var progressPercentage: Double {
        guard requirement > 0 else { return 0 }
        return min(Double(currentProgress) / Double(requirement), 1.0)
    }
}

// MARK: - AchievementCategory

enum AchievementCategory: String, Codable, CaseIterable, Hashable, LocalizedLabel {
    case collection = "Collection"
    case completion = "Complétion"
    case time = "Temps de jeu"
    case exploration = "Exploration"
    case social = "Social"
    case dedication = "Dévotion"

    var icon: String {
        switch self {
        case .collection: return "books.vertical"
        case .completion: return "checkmark.seal"
        case .time: return "clock"
        case .exploration: return "safari"
        case .social: return "person.2"
        case .dedication: return "flame"
        }
    }
}

// MARK: - AchievementDefinition

struct AchievementDefinition {
    let id: String
    let title: String
    let description: String
    let icon: String
    let category: AchievementCategory
    let requirement: Int
}

enum AchievementDefinitions {
    static let all: [AchievementDefinition] = [
        // Collection
        AchievementDefinition(id: "first_game", title: String(localized: "Premier pas"), description: String(localized: "Ajoute ton premier jeu"), icon: "🎮", category: .collection, requirement: 1),
        AchievementDefinition(id: "collector_10", title: String(localized: "Collectionneur"), description: String(localized: "Ajoute 10 jeux à ta bibliothèque"), icon: "📚", category: .collection, requirement: 10),
        AchievementDefinition(id: "collector_50", title: String(localized: "Grand collectionneur"), description: String(localized: "Ajoute 50 jeux à ta bibliothèque"), icon: "🏛️", category: .collection, requirement: 50),
        AchievementDefinition(id: "collector_100", title: String(localized: "Bibliothécaire"), description: String(localized: "Ajoute 100 jeux à ta bibliothèque"), icon: "📖", category: .collection, requirement: 100),

        // Completion
        AchievementDefinition(id: "complete_10", title: String(localized: "Finisseur"), description: String(localized: "Termine 10 jeux"), icon: "✅", category: .completion, requirement: 10),
        AchievementDefinition(id: "complete_25", title: String(localized: "Marathonien"), description: String(localized: "Termine 25 jeux"), icon: "🏅", category: .completion, requirement: 25),
        AchievementDefinition(id: "platinum_5", title: String(localized: "Platine"), description: String(localized: "Obtiens 5 platines"), icon: "💎", category: .completion, requirement: 5),

        // Time
        AchievementDefinition(id: "time_100", title: String(localized: "Joueur assidu"), description: String(localized: "Joue pendant 100 heures"), icon: "⏰", category: .time, requirement: 100),
        AchievementDefinition(id: "time_500", title: String(localized: "Vétéran"), description: String(localized: "Joue pendant 500 heures"), icon: "🕐", category: .time, requirement: 500),
        AchievementDefinition(id: "time_1000", title: String(localized: "Légende"), description: String(localized: "Joue pendant 1000 heures"), icon: "👑", category: .time, requirement: 1000),

        // Exploration
        AchievementDefinition(id: "genres_5", title: String(localized: "Explorateur"), description: String(localized: "Joue à 5 genres différents"), icon: "🧭", category: .exploration, requirement: 5),
        AchievementDefinition(id: "platforms_3", title: String(localized: "Multi-plateforme"), description: String(localized: "Joue sur 3 plateformes différentes"), icon: "🖥️", category: .exploration, requirement: 3),
        AchievementDefinition(id: "indie_lover", title: String(localized: "Indie lover"), description: String(localized: "Joue à 20 jeux indépendants"), icon: "🎨", category: .exploration, requirement: 20),
        AchievementDefinition(id: "retro_gamer", title: String(localized: "Rétro gamer"), description: String(localized: "Joue à 10 jeux d'avant 2000"), icon: "👾", category: .exploration, requirement: 10),
        AchievementDefinition(id: "favorite_genre", title: String(localized: "Spécialiste"), description: String(localized: "Joue à 10 jeux du même genre"), icon: "🎯", category: .exploration, requirement: 10),

        // Social
        AchievementDefinition(id: "reviews_10", title: String(localized: "Critique"), description: String(localized: "Écris 10 critiques"), icon: "✍️", category: .social, requirement: 10),
        AchievementDefinition(id: "lists_5", title: String(localized: "Curateur"), description: String(localized: "Crée 5 listes"), icon: "📋", category: .social, requirement: 5),

        // Dedication
        AchievementDefinition(id: "streak_7", title: String(localized: "Régulier"), description: String(localized: "Joue 7 jours de suite"), icon: "🔥", category: .dedication, requirement: 7),
        AchievementDefinition(id: "streak_30", title: String(localized: "Inarrêtable"), description: String(localized: "Joue 30 jours de suite"), icon: "💪", category: .dedication, requirement: 30),
    ]
}

// MARK: - GameNotification

struct GameNotification: Identifiable, Codable {
    var id = UUID()
    var gameId: UUID
    var gameTitle: String
    var releaseDate: Date
    var isEnabled: Bool = true
    var notifyDaysBefore: Int = 1
}

// MARK: - CustomTag

struct CustomTag: Identifiable, Codable, Hashable {
    var id: UUID
    var name: String
    var colorHex: String
    var icon: String

    init(id: UUID = UUID(), name: String, colorHex: String, icon: String) {
        self.id = id
        self.name = name
        self.colorHex = colorHex
        self.icon = icon
    }

    var color: Color {
        Color(hex: colorHex)
    }

    static let suggestions: [CustomTag] = [
        CustomTag(name: String(localized: "Chef-d'œuvre"), colorHex: "FFD700", icon: "crown"),
        CustomTag(name: String(localized: "Multijoueur"), colorHex: "4A90D9", icon: "person.2.fill"),
        CustomTag(name: String(localized: "Solo"), colorHex: "9B59B6", icon: "person.fill"),
        CustomTag(name: String(localized: "Coop"), colorHex: "2ECC71", icon: "person.3.fill"),
        CustomTag(name: String(localized: "Compétitif"), colorHex: "E74C3C", icon: "flame.fill"),
        CustomTag(name: String(localized: "Détente"), colorHex: "1ABC9C", icon: "leaf.fill"),
        CustomTag(name: String(localized: "Histoire"), colorHex: "E67E22", icon: "book.fill"),
        CustomTag(name: String(localized: "Nostalgie"), colorHex: "F39C12", icon: "clock.arrow.circlepath"),
    ]
}
