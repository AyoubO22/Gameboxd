//
//  RecommendationService.swift
//  Gameboxd
//
//  The optional recommendations server (kwestd-backend, in Java). It has no accounts of its
//  own for the app's players: it opens a short session from the token of the main server.
//

import CryptoKit
import Foundation

nonisolated struct Recommendations: Decodable {
    struct Pick: Decodable {
        let title: String
        /// The game of yours that weighed most in this choice.
        let because: String?
    }

    /// "COLLABORATIVE" (from your games) or "POPULARITY" (too few games to go by).
    let strategy: String
    let games: [Pick]
}

@MainActor
final class RecommendationService {
    static let shared = RecommendationService()

    private nonisolated struct Access: Decodable {
        let accessToken: String

        enum CodingKeys: String, CodingKey { case accessToken = "access_token" }
    }

    private nonisolated struct LibraryChange: Encodable {
        let upsert: [RemoteLibraryGame]
        let removeAll: Bool
    }

    /// Gives up quickly: the shelf is a bonus, and deleting an account waits for `forget`.
    private let session: URLSession = {
        let config = URLSessionConfiguration.ephemeral
        config.timeoutIntervalForRequest = 8
        return URLSession(configuration: config)
    }()

    /// Replaces the server's copy of the collection with `library` (empty for a private
    /// profile), then asks what to play next.
    func recommendations(for library: [RemoteLibraryGame]) async throws -> Recommendations {
        let access = try await signIn()
        for (index, batch) in Self.batches(library).enumerated() {
            // The profile may have been made private since the previous batch.
            guard batch.isEmpty || SocialService.shared.isSharing else { throw CancellationError() }
            _ = try await send("POST", "/api/v1/library/sync", access: access,
                               body: LibraryChange(upsert: batch, removeAll: index == 0))
        }
        let answer = try await send("GET", "/api/v1/me/recommendations?limit=20", access: access)
        return try JSONDecoder().decode(Recommendations.self, from: answer)
    }

    /// Erases the player there (profile made private, or account deleted). When that server is
    /// down it does so by itself 30 days after the last session.
    func forget() async {
        guard BackendConfig.recommendationsURL != nil, Backend.shared.token != nil else { return }
        do {
            _ = try await send("DELETE", "/api/v1/me", access: try await signIn())
        } catch {
            #if DEBUG
            print("RecommendationService: forget failed: \(error)")
            #endif
        }
    }

    /// The server takes 500 games at a time. Never empty: an empty collection is sent too.
    nonisolated static func batches(_ games: [RemoteLibraryGame], size: Int = 500) -> [[RemoteLibraryGame]] {
        guard !games.isEmpty else { return [[]] }
        return stride(from: 0, to: games.count, by: size).map { Array(games[$0..<min($0 + size, games.count)]) }
    }

    /// Changes when something that weighs on the recommendations does, in whatever order the games are.
    nonisolated static func fingerprint(_ games: [RemoteLibraryGame]) -> String {
        let lines = games.map { "\($0.gameId.serverId)|\($0.title)|\($0.status)|\($0.rating)|\($0.playMinutes)|\($0.isFavorite)" }
        return SHA256.hash(data: Data(lines.sorted().joined(separator: "\n").utf8)).map { String(format: "%02x", $0) }.joined()
    }

    private func signIn() async throws -> String {
        guard let token = Backend.shared.token else { throw URLError(.userAuthenticationRequired) }
        let answer = try await send("POST", "/api/v1/auth/pocketbase", body: ["token": token])
        return try JSONDecoder().decode(Access.self, from: answer).accessToken
    }

    private func send(_ method: String, _ path: String, access: String? = nil, body: (any Encodable)? = nil) async throws -> Data {
        guard let base = BackendConfig.recommendationsURL, let url = URL(string: path, relativeTo: base) else { throw URLError(.badURL) }
        var request = URLRequest(url: url)
        request.httpMethod = method
        if let access { request.setValue("Bearer \(access)", forHTTPHeaderField: "Authorization") }
        if let body {
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            request.httpBody = try Backend.encoder.encode(body)
        }
        let (data, response) = try await session.data(for: request)
        let status = (response as? HTTPURLResponse)?.statusCode ?? 0
        guard (200..<300).contains(status) else { throw BackendError(status: status, message: "recommendations") }
        return data
    }
}
