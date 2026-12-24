//
//  OnlineBackup.swift
//  Gameboxd
//
//  Private backup of everything you write (games with their notes, diary, lists, tags,
//  goals, profile) in the server's `backups` collection, which only its owner can read.
//  LibrarySync is the public mirror friends browse; this is what a new phone starts from.
//

import CryptoKit
import Foundation

/// What a backup holds. Not in it: linked accounts (their sign-in stays on the phone),
/// stickers (earned again from the games) and what the game database gives back
/// (descriptions, screenshots).
struct BackupContent: Codable {
    var games: [Game]
    var playSessions: [PlaySession]
    var gameLists: [GameList]
    var customTags: [CustomTag]
    var monthlyGoals: [MonthlyGoal]
    var completedGoals: [MonthlyGoal]
    var achievements: [Achievement]
    var userProfile: UserProfile

    /// JSON (same content, same bytes), compressed, in base64 to travel as text.
    func packed() throws -> String {
        let encoder = JSONEncoder()
        encoder.outputFormatting = .sortedKeys
        return try (encoder.encode(self) as NSData).compressed(using: .zlib).base64EncodedString()
    }

    init(packed: String) throws {
        guard let data = Data(base64Encoded: packed) else { throw CocoaError(.coderReadCorrupt) }
        self = try JSONDecoder().decode(Self.self, from: (data as NSData).decompressed(using: .zlib) as Data)
    }
}

extension BackupContent {
    init(store: GameStore) {
        games = store.myGames.map { game in
            var game = game
            game.description = nil
            game.screenshotURLs = []
            return game
        }
        playSessions = store.playSessions
        gameLists = store.gameLists
        customTags = store.customTags
        monthlyGoals = store.monthlyGoals
        completedGoals = store.completedGoals
        achievements = store.achievements
        userProfile = store.userProfile
    }
}

extension GameStore {
    /// Adds what this phone doesn't have. What it has is never replaced, except the profile
    /// of a phone with no games yet.
    func merge(_ backup: BackupContent) {
        func missing<T: Identifiable>(_ items: [T], from local: [T]) -> [T] {
            let ids = Set(local.map(\.id))
            return items.filter { !ids.contains($0.id) }
        }
        if myGames.isEmpty {
            // The sign-in fields belong to this phone's session.
            var profile = backup.userProfile
            profile.username = userProfile.username
            profile.email = userProfile.email
            profile.authProvider = userProfile.authProvider
            profile.authProviderUserId = userProfile.authProviderUserId
            profile.needsUsernameSetup = userProfile.needsUsernameSetup
            userProfile = profile
        }
        // The two lists a new phone starts with are the same ones the backup has.
        if !backup.gameLists.isEmpty { gameLists.removeAll { $0.isDefault && $0.gameIds.isEmpty } }

        myGames += missing(backup.games, from: myGames)
        playSessions = (playSessions + missing(backup.playSessions, from: playSessions)).sorted { $0.date > $1.date }
        gameLists += missing(backup.gameLists, from: gameLists)
        customTags += missing(backup.customTags, from: customTags)
        completedGoals += missing(backup.completedGoals, from: completedGoals)
        monthlyGoals += missing(backup.monthlyGoals, from: monthlyGoals + completedGoals)
        let unlocked = Dictionary(backup.achievements.filter(\.isUnlocked).map { ($0.id, $0) }, uniquingKeysWith: { a, _ in a })
        achievements = achievements.map { $0.isUnlocked ? $0 : unlocked[$0.id] ?? $0 }

        saveUserProfile(syncWidget: false)
        savePlaySessions()
        saveGameLists()
        saveCustomTags()
        saveMonthlyGoals()
        saveAchievements()
        saveGames()
    }
}

@MainActor
@Observable
final class OnlineBackup {
    static let shared = OnlineBackup()

    /// What this phone remembers about each account's backup.
    private struct State: Codable {
        /// Revisions this phone wrote: the last one confirmed, and one whose answer never came.
        var revisions: [String] = []
        /// Of the last content sent, to skip an upload that would change nothing.
        var digest = ""
        var isOff = false
        /// Turned off, but the online copy couldn't be deleted yet.
        var mustErase = false
    }

    private struct Record: Codable {
        var id: String?
        var user_id: String?
        var revision: String
        var payload: String?
    }

    private static let stateKey = "gameboxd_online_backup"
    private let account = AccountService.shared
    private let backend = Backend.shared
    private var states: [String: State]
    private var pending: Task<Void, Never>?
    /// The last run started: the next one waits for it.
    private var running: Task<Bool, Never>?

    private init() {
        states = UserDefaults.standard.data(forKey: Self.stateKey)
            .flatMap { try? JSONDecoder().decode([String: State].self, from: $0) } ?? [:]
    }

    /// "Sauvegarde en ligne" (Réglages), for the signed-in account. Turning it off deletes
    /// the online copy.
    var isOn: Bool {
        get { account.profile.map { !state(of: $0.id).isOff } ?? false }
        set {
            guard let me = account.profile?.id, newValue == state(of: me).isOff else { return }
            update(me) { $0 = State(isOff: !newValue, mustErase: !newValue) }
            guard let store = LibrarySync.shared.store else { return }
            Task { await sync(store) }
        }
    }

    /// Called after every save. Waits for a pause (5 s) so a burst of edits makes one upload.
    func schedule(_ store: GameStore) {
        // Only the app's own store: tests and the demo shelf have others.
        guard account.isSignedIn, store === LibrarySync.shared.store else { return }
        pending?.cancel()
        pending = Task {
            try? await Task.sleep(for: .seconds(5))
            guard !Task.isCancelled else { return }
            await sync(store)
        }
    }

    func forget(_ id: UUID) {
        states[id.serverId] = nil
        saveStates()
    }

    /// Takes in what's online if this phone hasn't seen it, then sends what the phone has.
    /// False when the online copy couldn't be read, so its games may still be on their way.
    @discardableResult
    func sync(_ store: GameStore) async -> Bool {
        let previous = running
        let run = Task {
            _ = await previous?.value
            return await syncNow(store)
        }
        running = run
        return await run.value
    }

    private func syncNow(_ store: GameStore) async -> Bool {
        guard let me = account.profile?.id, store.currentAccountId == me else { return true }
        /// The network takes time: stop if the account changed or the backup was turned off meanwhile.
        func isStillMine() -> Bool {
            account.profile?.id == me && store.currentAccountId == me && !state(of: me).isOff
        }
        let path = "/api/collections/backups/records"

        if state(of: me).isOff {
            guard state(of: me).mustErase else { return true }
            do {
                try await backend.send("DELETE", "\(path)/\(me.serverId)")
            } catch let error as BackendError where error.status == 404 { // nothing online
            } catch { return true }
            update(me) { $0.mustErase = false }
            return true
        }

        let online: Record?
        do {
            online = try await read("\(path)/\(me.serverId)", fields: "revision")
            guard isStillMine() else { return false }
            if let online, !state(of: me).revisions.contains(online.revision) {
                // A new phone, or another phone wrote since: take it in before replacing it.
                let full = try await read("\(path)/\(me.serverId)", fields: "revision,payload")
                guard isStillMine() else { return false }
                if let payload = full?.payload { store.merge(try BackupContent(packed: payload)) }
            }
        } catch {
            log("reading", error)
            return false // never replace a copy this phone couldn't read
        }

        do {
            let payload = try BackupContent(store: store).packed()
            let digest = SHA256.hash(data: Data(payload.utf8)).map { String(format: "%02x", $0) }.joined()
            if online != nil, digest == state(of: me).digest { return true }
            var record = Record(revision: UUID().serverId, payload: payload)
            // Remembered before sending: if the answer gets lost, this phone still knows its own copy.
            update(me) { $0.revisions = $0.revisions.suffix(1) + [record.revision] }
            if online == nil {
                record.id = me.serverId
                record.user_id = me.serverId
                try await backend.send("POST", path, query: ["fields": "revision"], body: record)
            } else {
                try await backend.send("PATCH", "\(path)/\(me.serverId)", query: ["fields": "revision"], body: record)
            }
            update(me) {
                $0.revisions = [record.revision]
                $0.digest = digest
            }
        } catch {
            log("sending", error) // offline: the next change or launch tries again
        }
        return true
    }

    /// Nil when there's no backup yet.
    private func read(_ path: String, fields: String) async throws -> Record? {
        do {
            return try await backend.send("GET", path, query: ["fields": fields]) as Record
        } catch let error as BackendError where error.status == 404 {
            return nil
        }
    }

    // MARK: - State

    private func state(of id: UUID) -> State { states[id.serverId] ?? State() }

    private func update(_ id: UUID, _ change: (inout State) -> Void) {
        change(&states[id.serverId, default: State()])
        saveStates()
    }

    private func saveStates() {
        UserDefaults.standard.set(try? JSONEncoder().encode(states), forKey: Self.stateKey)
    }

    private func log(_ step: String, _ error: Error) {
        #if DEBUG
        print("OnlineBackup: \(step) failed: \(error)")
        #endif
    }
}
