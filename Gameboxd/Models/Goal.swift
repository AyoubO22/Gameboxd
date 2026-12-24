//
//  Goal.swift
//  Gameboxd
//
//  Monthly goals model
//

import Foundation

struct MonthlyGoal: Identifiable, Codable, Equatable {
    var id = UUID()
    var title: String
    var description: String
    var icon: String
    var type: GoalType
    var target: Int
    var current: Int
    var month: Date = Date()
    var completedDate: Date?
    
    var isCompleted: Bool {
        current >= target
    }
}

enum GoalType: String, Codable, CaseIterable {
    case gamesCompleted = "games_completed"
    case hoursPlayed = "hours_played"
    case reviewsWritten = "reviews_written"
    case newGames = "new_games"
    case platinums = "platinums"
    case backlogCleared = "backlog_cleared"
    
    var title: String {
        switch self {
        case .gamesCompleted: return String(localized: "Jeux terminés")
        case .hoursPlayed: return String(localized: "Heures jouées")
        case .reviewsWritten: return String(localized: "Critiques écrites")
        case .newGames: return String(localized: "Nouveaux jeux")
        case .platinums: return String(localized: "Platines obtenus")
        case .backlogCleared: return String(localized: "Backlog réduit")
        }
    }
    
    var icon: String {
        switch self {
        case .gamesCompleted: return "checkmark.circle.fill"
        case .hoursPlayed: return "clock.fill"
        case .reviewsWritten: return "text.quote"
        case .newGames: return "plus.circle.fill"
        case .platinums: return "star.circle.fill"
        case .backlogCleared: return "tray.full.fill"
        }
    }
    
    var description: String {
        switch self {
        case .gamesCompleted: return String(localized: "Termine des jeux ce mois")
        case .hoursPlayed: return String(localized: "Cumule des heures de jeu")
        case .reviewsWritten: return String(localized: "Écris des critiques")
        case .newGames: return String(localized: "Ajoute des jeux à ta bibliothèque")
        case .platinums: return String(localized: "Obtiens des trophées platine")
        case .backlogCleared: return String(localized: "Termine des jeux du backlog")
        }
    }
    
    var unit: String {
        switch self {
        case .gamesCompleted: return String(localized: "jeux")
        case .hoursPlayed: return String(localized: "heures")
        case .reviewsWritten: return String(localized: "critiques")
        case .newGames: return String(localized: "jeux")
        case .platinums: return String(localized: "platines")
        case .backlogCleared: return String(localized: "jeux")
        }
    }
}

struct GoalSuggestion {
    let title: String
    let description: String
    let icon: String
    let type: GoalType
    let defaultTarget: Int
}

struct GoalSuggestions {
    static let all: [GoalSuggestion] = [
        GoalSuggestion(title: String(localized: "Finir 3 jeux"), description: String(localized: "Termine 3 jeux ce mois"), icon: "checkmark.circle.fill", type: .gamesCompleted, defaultTarget: 3),
        GoalSuggestion(title: String(localized: "50 heures de jeu"), description: String(localized: "Joue au moins 50 heures"), icon: "clock.fill", type: .hoursPlayed, defaultTarget: 50),
        GoalSuggestion(title: String(localized: "5 critiques"), description: String(localized: "Partage ton avis sur 5 jeux"), icon: "text.quote", type: .reviewsWritten, defaultTarget: 5),
        GoalSuggestion(title: String(localized: "Réduire le backlog"), description: String(localized: "Joue à 5 jeux de ton backlog"), icon: "tray.full.fill", type: .backlogCleared, defaultTarget: 5)
    ]
}
