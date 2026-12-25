//
//  GameStore+Recommendations.swift
//  Gameboxd
//
//  Discover's "Jeux pour toi" shelf, from the optional recommendations server.
//

import Foundation

/// The last shelf received, kept so Discover opens with it.
struct RecommendationShelf: Codable {
    let date: Date
    /// The collection it was made from (`RecommendationService.fingerprint`).
    let library: String
    let isPersonal: Bool
    /// The games of yours behind these choices, most telling first.
    let because: [String]
    let games: [Game]

    var subtitle: String {
        guard isPersonal else { return String(localized: "Populaires auprès des joueurs") }
        guard !because.isEmpty else { return String(localized: "Des jeux choisis selon tes goûts") }
        let titles = because.prefix(2).formatted(.list(type: .and).locale(.app))
        return String(localized: "Parce que tu as joué à \(titles)")
    }

    func isCurrent(for library: String, now: Date = Date()) -> Bool {
        self.library == library && now.timeIntervalSince(date) < 6 * 3600
    }
}

extension GameStore {
    func loadRecommendations() {
        guard BackendConfig.recommendationsURL != nil else { return }
        recommendationShelf = load(RecommendationShelf.self, key: StorageKeys.recommendations)
    }

    /// Asks again when the collection changed or the shelf is a few hours old. Silent when
    /// signed out, offline or without that server.
    func refreshRecommendations(force: Bool = false) async {
        guard BackendConfig.recommendationsURL != nil, !isRefreshingRecommendations,
              let me = AccountService.shared.profile?.id, me == currentAccountId else { return }
        let library: [RemoteLibraryGame] = SocialService.shared.isSharing ? myGames.map { game in
            var remote = RemoteLibraryGame(owner: me, game: game)
            remote.review = nil // of no use there
            return remote
        } : []
        let fingerprint = RecommendationService.fingerprint(library)
        if !force, let shelf = recommendationShelf, shelf.isCurrent(for: fingerprint) { return }

        isRefreshingRecommendations = true
        defer { isRefreshingRecommendations = false }
        do {
            let answer = try await RecommendationService.shared.recommendations(for: library)
            let known = recommendationShelf?.games ?? []
            var games: [Game] = []
            var because: [String] = []
            for pick in answer.games where games.count < 10 {
                guard let game = try await catalogGame(titled: pick.title, known: known), !isInLibrary(game) else { continue }
                games.append(game)
                if let title = pick.because, !because.contains(title) { because.append(title) }
            }
            guard me == currentAccountId else { return } // switched account meanwhile
            let shelf = RecommendationShelf(date: Date(), library: fingerprint, isPersonal: answer.strategy == "COLLABORATIVE",
                                            because: because, games: games)
            recommendationShelf = shelf
            fileStore.save(shelf, key: StorageKeys.recommendations)
        } catch {
            if error is CancellationError || (error as? URLError)?.code == .cancelled { return } // left Discover
            recommendationShelf = nil
            print("Error fetching recommendations: \(error)")
        }
    }

    /// The recommended title as the games database knows it (cover, id, details), or nil.
    private func catalogGame(titled title: String, known: [Game]) async throws -> Game? {
        let wanted = RAWGService.baseTitle(title)
        if let game = known.first(where: { RAWGService.baseTitle($0.title) == wanted }) { return game }
        let found = try await rawgService.searchGames(query: title, pageSize: 5).map { $0.toGame() }
        guard var game = found.first(where: { RAWGService.baseTitle($0.title) == wanted }) else { return nil }
        if IGDBService.shared.isConfigured,
           let art = try? await IGDBService.shared.boxArtURL(title: game.title, year: game.releaseYear) {
            game.boxArtURL = art.absoluteString
        }
        return game
    }
}
