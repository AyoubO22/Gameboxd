//
//  SocialService.swift
//  Gameboxd
//
//  Following players and seeing what they play (server collections `follows` and
//  `activities`, see server/pb_migrations). Needs an account; without one it stays idle.
//

import Foundation

/// One shared moment: a session, a finished game, a rating, a review.
nonisolated struct RemoteActivity: Codable, Identifiable, Equatable {
    enum Kind: String, Codable {
        case played, completed, platinum, rated, reviewed, added

        var verb: String {
            switch self {
            case .played: String(localized: "a joué à")
            case .completed: String(localized: "a terminé")
            case .platinum: String(localized: "a platiné")
            case .rated: String(localized: "a noté")
            case .reviewed: String(localized: "a critiqué")
            case .added: String(localized: "a ajouté")
            }
        }
    }

    /// The author, embedded by the query (`expand=user_id`).
    struct Author: Codable, Equatable {
        let username: String
        let displayName: String?

        enum CodingKeys: String, CodingKey {
            case username
            case displayName = "display_name"
        }
    }

    let id: UUID
    let userId: UUID
    let kind: Kind
    let gameTitle: String
    let gameCoverURL: String?
    let rating: Double?
    let review: String?
    let minutes: Int?
    let createdAt: Date
    /// Added by the server to each activity (pb_hooks); nil on a server without them yet.
    let likes: Int?
    let liked: Bool?
    let comments: Int?
    private let expand: Expand?
    var author: Author? { expand?.user }

    struct Expand: Codable, Equatable {
        let user: Author?
        enum CodingKeys: String, CodingKey { case user = "user_id" }
    }

    enum CodingKeys: String, CodingKey {
        case id, kind, rating, review, minutes, likes, liked, comments
        case userId = "user_id"
        case gameTitle = "game_title"
        case gameCoverURL = "game_cover_url"
        case expand
        case createdAt = "created_at"
    }
}

/// A comment under an activity.
nonisolated struct RemoteComment: Codable, Identifiable, Equatable {
    static let maxLength = 500

    let id: UUID
    let activityId: UUID
    let userId: UUID
    let text: String
    let createdAt: Date
    private let expand: RemoteActivity.Expand?
    var author: RemoteActivity.Author? { expand?.user }

    enum CodingKeys: String, CodingKey {
        case id, text, expand
        case activityId = "activity_id"
        case userId = "user_id"
        case createdAt = "created_at"
    }

    /// Spaces around it removed; nil when there's nothing to send or it's too long. The
    /// server counts Unicode scalars, not characters as shown (an emoji can hold several).
    static func sendable(_ text: String) -> String? {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty || trimmed.unicodeScalars.count > maxLength ? nil : trimmed
    }
}

/// Likes and comments of one activity, as shown under it.
nonisolated struct Reactions: Equatable {
    var likes: Int
    var liked: Bool
    var comments: Int

    mutating func toggleLike() {
        liked.toggle()
        likes = max(0, likes + (liked ? 1 : -1))
    }
}

/// What can be reported to the person who runs the server.
nonisolated enum ReportKind: String { case player, activity, comment }

nonisolated enum ReportReason: String, CaseIterable {
    case harassment, hate, sexual, spam, other

    var label: String {
        switch self {
        case .harassment: String(localized: "Harcèlement ou menaces")
        case .hate: String(localized: "Propos haineux")
        case .sexual: String(localized: "Contenu sexuel ou choquant")
        case .spam: String(localized: "Spam ou arnaque")
        case .other: String(localized: "Autre chose")
        }
    }
}

/// What the app sends when something worth sharing happens.
nonisolated private struct NewActivity: Encodable {
    let user_id: String
    let kind: String
    let game_title: String
    let game_cover_url: String?
    let rating: Double?
    let review: String?
    let minutes: Int?
}

nonisolated private struct SteamLinkResponse: Decodable {
    let url: URL
}

nonisolated private struct Follow: Codable {
    let follower_id: UUID
    let followee_id: UUID
}

nonisolated private struct Block: Decodable {
    let blocked_id: UUID
}

nonisolated private struct RecordId: Decodable {
    let id: String
}

nonisolated private struct NewFollow: Encodable {
    let follower_id: String
    let followee_id: String
}

@MainActor
@Observable
final class SocialService {
    static let shared = SocialService()

    /// Ids of the players you follow.
    private(set) var following: Set<UUID> = []
    /// Ids of the players you blocked.
    private(set) var blocked: Set<UUID> = []
    /// Likes and comments of the activities on screen, shared by the feed and the player pages.
    private(set) var reactions: [UUID: Reactions] = [:]
    /// Activities you just deleted, gone from the lists already loaded.
    private var deletedActivities: Set<UUID> = []
    /// Likes on their way to the server: a second tap waits its turn.
    private var pendingLikes: Set<UUID> = []

    /// Public profile (Réglages): your collection and activity are visible to other players.
    /// On by default. Stored in `profiles.is_public`, so the server enforces it: while it's
    /// off, nobody else can read your collection or activity.
    var isSharing: Bool {
        get {
            if hasLegacyPrivateChoice { return false }
            return account.profile?.isPublic ?? true
        }
        set {
            guard newValue != isSharing, account.isSignedIn else { return }
            Task { await setSharing(newValue) }
        }
    }

    /// Before this setting lived on the account, "private" was one switch for the whole
    /// phone, without knowing which account turned it off. Every account on this phone
    /// stays private until it has carried that choice over (or turned sharing back on).
    private static let legacySharingKey = "gameboxd_share_activity"
    private static let legacyCarriedOverKey = "gameboxd_share_activity_carried_over"

    private var hasLegacyPrivateChoice: Bool {
        guard UserDefaults.standard.object(forKey: Self.legacySharingKey) as? Bool == false,
              let myId else { return false }
        let done = UserDefaults.standard.stringArray(forKey: Self.legacyCarriedOverKey) ?? []
        return !done.contains(myId.uuidString)
    }

    private func setSharing(_ value: Bool) async {
        guard let id = myId else { return }
        do {
            try await account.setPublic(value)
        } catch {
            return // setPublic already put the switch back
        }
        var done = UserDefaults.standard.stringArray(forKey: Self.legacyCarriedOverKey) ?? []
        if !done.contains(id.uuidString) {
            done.append(id.uuidString)
            UserDefaults.standard.set(done, forKey: Self.legacyCarriedOverKey)
        }
        if value {
            await LibrarySync.shared.pushCurrent()
        } else {
            await LibrarySync.shared.removeAll()
            await RecommendationService.shared.forget()
        }
    }

    /// Carries the old phone-wide "private" choice over to the signed-in account. Run at
    /// launch and after sign-in, before the collection is pushed.
    func migrateLegacySharing() async {
        guard hasLegacyPrivateChoice else { return }
        await setSharing(false)
    }

    private let account = AccountService.shared
    private let backend = Backend.shared

    /// The signed-in player's id; nil (so everything stays idle) when signed out.
    private var myId: UUID? { account.isSignedIn ? account.profile?.id : nil }

    // MARK: - Players

    /// Players whose pseudo contains `query`, yourself excluded.
    func searchPlayers(_ query: String) async throws -> [RemoteProfile] {
        // Pseudos are [a-z0-9_]: anything else can't match, and stays out of the filter.
        let text = query.lowercased().filter { $0.isASCII && ($0.isLetter || $0.isNumber || $0 == "_") }
        guard myId != nil, text.count >= 2 else { return [] }
        let players: [RemoteProfile] = try await backend.list("users", filter: "username ~ \(Backend.quoted(text))",
                                                              sort: "username", limit: 20)
        return players.filter { $0.id != myId && !blocked.contains($0.id) }
    }

    func profiles(ids: Set<UUID>) async throws -> [RemoteProfile] {
        guard myId != nil, !ids.isEmpty else { return [] }
        let players: [RemoteProfile] = try await backend.list("users", where: "id", in: ids.map(\.serverId))
        return players.sorted { $0.username < $1.username }
    }

    func counts(for id: UUID) async throws -> (followers: Int, following: Int) {
        guard myId != nil else { return (0, 0) }
        async let followers = backend.count("follows", filter: "followee_id = \(Backend.quoted(id.serverId))")
        async let following = backend.count("follows", filter: "follower_id = \(Backend.quoted(id.serverId))")
        return try await (followers, following)
    }

    // MARK: - Steam

    /// Steam's sign-in page. Signing in there proves you own the Steam account, and only
    /// then does your profile show its id so your Steam friends can find you: the app
    /// itself can't write it (server/pb_hooks: the steam-link route and the users rules).
    func steamLinkURL() async throws -> URL {
        guard myId != nil else { throw AccountError.notConfigured }
        let response: SteamLinkResponse = try await backend.send("POST", "/api/gameboxd/steam-link")
        return response.url
    }

    /// Your Steam friends who have a Gameboxd account (needs a public Steam friend list).
    func steamFriendsOnGameboxd(steamId: String) async -> [RemoteProfile] {
        guard myId != nil else { return [] }
        let ids = await SteamService.shared.friendIds(steamId: steamId).filter { $0.allSatisfy(\.isNumber) }
        guard !ids.isEmpty else { return [] }
        let players: [RemoteProfile] = (try? await backend.list("users", where: "steam_id", in: ids)) ?? []
        return players.filter { $0.id != myId }
    }

    /// What the players you follow are playing on Steam right now, by player id.
    func nowPlaying() async -> [UUID: String] {
        guard let players = try? await profiles(ids: following) else { return [:] }
        let bySteamId = Dictionary(players.compactMap { p in p.steamId.map { ($0, p.id) } }, uniquingKeysWith: { a, _ in a })
        let summaries = await SteamService.shared.summaries(steamIds: Array(bySteamId.keys))
        var result: [UUID: String] = [:]
        for summary in summaries {
            if let game = summary.gameextrainfo, let id = bySteamId[summary.steamid] { result[id] = game }
        }
        return result
    }

    // MARK: - Following

    func loadFollowing() async {
        guard let myId else { following = []; blocked = []; return }
        let rows: [Follow]? = try? await backend.list("follows", filter: "follower_id = \(Backend.quoted(myId.serverId))", limit: 10_000)
        following = Set((rows ?? []).map(\.followee_id))
        let blocks: [Block]? = try? await backend.list("blocks", limit: 10_000) // the server only lists yours
        blocked = Set((blocks ?? []).map(\.blocked_id))
    }

    func follow(_ id: UUID) async throws {
        guard let myId else { return }
        following.insert(id) // optimistic: the button flips right away
        do {
            try await backend.send("POST", "/api/collections/follows/records",
                                   body: NewFollow(follower_id: myId.serverId, followee_id: id.serverId))
        } catch {
            following.remove(id)
            throw AccountService.translate(error)
        }
    }

    func unfollow(_ id: UUID) async throws {
        guard let myId else { return }
        following.remove(id)
        do {
            try await deleteRecords("follows", filter: "follower_id = \(Backend.quoted(myId.serverId)) && followee_id = \(Backend.quoted(id.serverId))")
        } catch {
            following.insert(id)
            throw AccountService.translate(error)
        }
    }

    // MARK: - Activity

    /// The server looks up who you follow itself: listing them here made the filter too long
    /// (and the feed fail) past about 67 players.
    static func feedFilter(for me: String) -> String {
        "user_id = \(Backend.quoted(me)) || user_id.follows_via_followee_id.follower_id ?= \(Backend.quoted(me))"
    }

    /// What you and the players you follow did lately, newest first.
    func feed() async throws -> [RemoteActivity] {
        guard let myId else { return [] }
        let feed: [RemoteActivity] = try await backend.list("activities", filter: Self.feedFilter(for: myId.serverId),
                                                            sort: "-created_at", expand: "user_id", limit: 60)
        remember(feed)
        return feed
    }

    func activities(of id: UUID) async throws -> [RemoteActivity] {
        guard myId != nil else { return [] }
        let list: [RemoteActivity] = try await backend.list("activities", filter: "user_id = \(Backend.quoted(id.serverId))",
                                                            sort: "-created_at", expand: "user_id", limit: 30)
        remember(list)
        return list
    }

    /// Shares something you did. Silent no-op when signed out, sharing is off, or offline:
    /// your own collection never depends on it.
    func publish(_ kind: RemoteActivity.Kind, game: Game, rating: Double? = nil, review: String? = nil, minutes: Int? = nil) {
        guard isSharing, let myId else { return }
        let activity = NewActivity(user_id: myId.serverId, kind: kind.rawValue, game_title: game.title,
                                   game_cover_url: RemoteImage.shareable(game.artURL?.absoluteString), rating: rating,
                                   review: review.map { String($0.prefix(2000)) }, minutes: minutes)
        Task {
            do {
                try await backend.send("POST", "/api/collections/activities/records", body: activity)
            } catch {
                #if DEBUG
                print("SocialService: sharing \(kind.rawValue) failed: \(error)")
                #endif
            }
        }
    }

    func deleteActivity(_ id: UUID) async throws {
        guard myId != nil else { return }
        do {
            try await backend.send("DELETE", "/api/collections/activities/records/\(id.serverId)")
            deletedActivities.insert(id)
        } catch {
            throw AccountService.translate(error)
        }
    }

    /// Deleted, or by a player you blocked, since the list was loaded.
    func isHidden(_ activity: RemoteActivity) -> Bool {
        deletedActivities.contains(activity.id) || blocked.contains(activity.userId)
    }

    // MARK: - Likes and comments

    /// Keeps the counts the server sent with these activities.
    func remember(_ activities: [RemoteActivity]) {
        for activity in activities where !pendingLikes.contains(activity.id) {
            guard let likes = activity.likes, let comments = activity.comments else { continue }
            reactions[activity.id] = Reactions(likes: likes, liked: activity.liked ?? false, comments: comments)
        }
    }

    func toggleLike(_ id: UUID) async throws {
        guard let myId, let before = reactions[id], !pendingLikes.contains(id) else { return }
        pendingLikes.insert(id)
        defer { pendingLikes.remove(id) }
        reactions[id]?.toggleLike() // optimistic: the heart fills right away
        do {
            if before.liked {
                try await deleteRecords("likes", filter: "activity_id = \(Backend.quoted(id.serverId)) && user_id = \(Backend.quoted(myId.serverId))")
            } else {
                try await backend.send("POST", "/api/collections/likes/records",
                                       body: ["activity_id": id.serverId, "user_id": myId.serverId])
            }
        } catch {
            reactions[id]?.toggleLike()
            throw AccountService.translate(error)
        }
    }

    /// The latest comments of an activity, oldest first.
    func comments(on id: UUID) async throws -> [RemoteComment] {
        guard myId != nil else { return [] }
        do {
            let latest: [RemoteComment] = try await backend.list("comments", filter: "activity_id = \(Backend.quoted(id.serverId))",
                                                                 sort: "-created_at", expand: "user_id", limit: 200)
            return latest.reversed()
        } catch {
            throw AccountService.translate(error)
        }
    }

    func addComment(_ text: String, on id: UUID) async throws -> RemoteComment {
        guard let myId else { throw AccountError.notConfigured }
        do {
            let comment: RemoteComment = try await backend.send(
                "POST", "/api/collections/comments/records", query: ["expand": "user_id"],
                body: ["activity_id": id.serverId, "user_id": myId.serverId, "text": text])
            reactions[id]?.comments += 1
            return comment
        } catch {
            throw AccountService.translate(error)
        }
    }

    func deleteComment(_ comment: RemoteComment) async throws {
        do {
            try await backend.send("DELETE", "/api/collections/comments/records/\(comment.id.serverId)")
            if let count = reactions[comment.activityId]?.comments { reactions[comment.activityId]?.comments = max(0, count - 1) }
        } catch {
            throw AccountService.translate(error)
        }
    }

    // MARK: - Blocking and reporting

    /// Neither of you sees the other any more; the server also ends the follows both ways.
    func block(_ id: UUID) async throws {
        guard let myId else { return }
        do {
            try await backend.send("POST", "/api/collections/blocks/records",
                                   body: ["blocker_id": myId.serverId, "blocked_id": id.serverId])
            blocked.insert(id)
            following.remove(id)
        } catch {
            throw AccountService.translate(error)
        }
    }

    func unblock(_ id: UUID) async throws {
        do {
            try await deleteRecords("blocks", filter: "blocked_id = \(Backend.quoted(id.serverId))")
            blocked.remove(id)
        } catch {
            throw AccountService.translate(error)
        }
    }

    func report(_ kind: ReportKind, id: UUID, reason: ReportReason) async throws {
        guard let myId else { return }
        do {
            try await backend.send("POST", "/api/collections/reports/records",
                                   body: ["reporter_id": myId.serverId, "kind": kind.rawValue, "target_id": id.serverId, "reason": reason.rawValue])
        } catch let error as BackendError where error.fields.values.contains("validation_not_unique") {
            // Already reported: nothing more to send.
        } catch {
            throw AccountService.translate(error)
        }
    }

    private func deleteRecords(_ collection: String, filter: String) async throws {
        let rows: [RecordId] = try await backend.list(collection, filter: filter)
        for row in rows { try await backend.send("DELETE", "/api/collections/\(collection)/records/\(row.id)") }
    }
}
