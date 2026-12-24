//
//  CommentsView.swift
//  Gameboxd
//
//  Reacting to what friends share: likes and comments under an activity, and the menu to
//  delete, report or block. The server decides who can see and do what
//  (server/pb_migrations/5_reactions.js).
//

import SwiftUI

// MARK: - Under each activity

/// Like, comment, and "…" under an activity. Empty until the server has sent the counts.
struct ReactionBar: View {
    let activity: RemoteActivity
    let isMine: Bool
    private let social = SocialService.shared

    @State private var showingComments = false
    @State private var error: String?

    var body: some View {
        if let reactions = social.reactions[activity.id] {
            HStack(spacing: DS.Spacing.lg) {
                Button(action: like) {
                    counter(reactions.likes, icon: reactions.liked ? "heart.fill" : "heart")
                        .foregroundStyle(reactions.liked ? Color.accent : Color.textSecondary)
                        .symbolEffect(.bounce, value: reactions.liked)
                }
                .accessibilityLabel(reactions.liked ? String(localized: "Ne plus aimer") : String(localized: "Aimer"))
                .accessibilityValue("\(reactions.likes) j'aime")

                Button { showingComments = true } label: {
                    counter(reactions.comments, icon: "bubble.right")
                        .foregroundStyle(Color.textSecondary)
                }
                .accessibilityLabel("Commenter")
                .accessibilityValue("\(reactions.comments) commentaires")

                Spacer()

                ModerationMenu(kind: .activity, targetId: activity.id, playerId: activity.userId,
                               playerName: activity.author?.username ?? "", isMine: isMine) {
                    try await social.deleteActivity(activity.id)
                }
            }
            .buttonStyle(.plain)
            .sheet(isPresented: $showingComments) {
                NavigationStack { CommentsView(activity: activity) }
            }
            .alert("Oups", isPresented: Binding(get: { error != nil }, set: { if !$0 { error = nil } })) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(error ?? "")
            }
        }
    }

    /// Icon and number, no number at zero, on an area big enough for a thumb.
    private func counter(_ count: Int, icon: String) -> some View {
        HStack(spacing: 5) {
            Image(systemName: icon)
            if count > 0 { Text(count, format: .number).monospacedDigit() }
        }
        .font(DS.Typography.bodyMedium)
        .frame(minWidth: 44, minHeight: 44, alignment: .leading)
        .contentShape(Rectangle())
    }

    private func like() {
        HapticManager.selection()
        Task {
            do {
                try await social.toggleLike(activity.id)
            } catch {
                self.error = error.localizedDescription
            }
        }
    }
}

// MARK: - Comments

struct CommentsView: View {
    let activity: RemoteActivity
    /// Comments to show without asking the server (simulator screenshots).
    var demo: [RemoteComment]?

    private let social = SocialService.shared
    private let account = AccountService.shared
    @Environment(\.dismiss) private var dismiss

    @State private var comments: [RemoteComment] = []
    @State private var isLoading = true
    @State private var loadFailed = false
    @State private var draft = ""
    @State private var isSending = false
    @State private var error: String?
    @FocusState private var isWriting: Bool

    private var isMyActivity: Bool { activity.userId == account.profile?.id }
    private var shown: [RemoteComment] { comments.filter { !social.blocked.contains($0.userId) } }

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 0) {
                ActivityRow(activity: activity, isMine: isMyActivity, showsReactions: false)

                if isLoading {
                    ProgressView().tint(.accent).frame(maxWidth: .infinity).padding(.top, DS.Spacing.xl)
                } else if loadFailed {
                    VStack(spacing: DS.Spacing.sm) {
                        Text("Les commentaires n'ont pas pu être chargés.")
                            .foregroundStyle(Color.textSecondary)
                        Button("Réessayer") { Task { await load() } }
                            .foregroundStyle(Color.accent)
                    }
                    .font(DS.Typography.body)
                    .frame(maxWidth: .infinity)
                    .padding(.top, DS.Spacing.xl)
                } else if shown.isEmpty {
                    Text("Aucun commentaire. Écris le premier.")
                        .font(DS.Typography.body)
                        .foregroundStyle(Color.textSecondary)
                        .frame(maxWidth: .infinity)
                        .padding(.top, DS.Spacing.xl)
                } else {
                    ForEach(shown) { comment in
                        CommentRow(comment: comment, isMine: comment.userId == account.profile?.id, canDelete: isMyActivity) {
                            try await social.deleteComment(comment)
                            comments.removeAll { $0.id == comment.id }
                        }
                    }
                }
            }
            .padding(.horizontal)
            .padding(.bottom, DS.Spacing.lg)
        }
        .scrollDismissesKeyboard(.interactively)
        .safeAreaInset(edge: .bottom) { composer }
        .background(Color.gbDark.ignoresSafeArea())
        .navigationTitle("Commentaires")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Fermer") { dismiss() }
            }
        }
        .task { await load() }
        .alert("Oups", isPresented: Binding(get: { error != nil }, set: { if !$0 { error = nil } })) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(error ?? "")
        }
    }

    private var composer: some View {
        let length = draft.unicodeScalars.count
        return HStack(alignment: .bottom, spacing: DS.Spacing.sm) {
            VStack(alignment: .trailing, spacing: 2) {
                TextField("Ajoute un commentaire", text: $draft, axis: .vertical)
                    .lineLimit(1...5)
                    .focused($isWriting)
                    .font(DS.Typography.body)
                    .foregroundStyle(Color.textPrimary)
                if length > RemoteComment.maxLength - 50 {
                    Text(verbatim: "\(length)/\(RemoteComment.maxLength)")
                        .font(DS.Typography.caption)
                        .foregroundStyle(length > RemoteComment.maxLength ? DS.Colors.error : Color.textTertiary)
                }
            }
            .padding(.horizontal, DS.Spacing.md)
            .padding(.vertical, 12)
            .background(Color.surfacePrimary, in: RoundedRectangle(cornerRadius: 22, style: .continuous))

            Button(action: send) {
                Image(systemName: "arrow.up")
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(Color.gbDark)
                    .frame(width: 44, height: 44)
                    .background(Color.accent, in: Circle())
            }
            .buttonStyle(.plain)
            .disabled(isSending || RemoteComment.sendable(draft) == nil)
            .opacity(isSending || RemoteComment.sendable(draft) == nil ? 0.4 : 1)
            .accessibilityLabel("Envoyer")
        }
        .padding(.horizontal)
        .padding(.vertical, DS.Spacing.sm)
        .background(Color.gbDark)
    }

    private func load() async {
        if let demo {
            comments = demo
            isLoading = false
            return
        }
        isLoading = true
        defer { isLoading = false }
        do {
            comments = try await social.comments(on: activity.id)
            loadFailed = false
        } catch {
            loadFailed = true
        }
    }

    private func send() {
        guard let text = RemoteComment.sendable(draft), !isSending else { return }
        isSending = true
        Task {
            defer { isSending = false }
            do {
                comments.append(try await social.addComment(text, on: activity.id))
                draft = "" // kept when sending fails
                loadFailed = false
                HapticManager.notification(.success)
            } catch {
                self.error = error.localizedDescription
            }
        }
    }
}

private struct CommentRow: View {
    let comment: RemoteComment
    let isMine: Bool
    /// Under your own activity you can delete anyone's comment.
    let canDelete: Bool
    let delete: () async throws -> Void

    var body: some View {
        let name = comment.author?.username ?? ""
        HStack(alignment: .top, spacing: DS.Spacing.sm) {
            PlayerAvatar(name: name, size: 32)
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: DS.Spacing.xs) {
                    Text(verbatim: "@\(name)")
                        .font(DS.Typography.captionMedium)
                        .foregroundStyle(Color.textPrimary)
                    Text(comment.createdAt, format: .relative(presentation: .named))
                        .font(DS.Typography.caption)
                        .foregroundStyle(Color.textTertiary)
                }
                Text(verbatim: comment.text)
                    .font(DS.Typography.body)
                    .foregroundStyle(Color.textPrimary)
            }
            Spacer(minLength: 0)
            ModerationMenu(kind: .comment, targetId: comment.id, playerId: comment.userId, playerName: name,
                           isMine: isMine, delete: isMine || canDelete ? delete : nil)
        }
        .padding(.vertical, DS.Spacing.sm)
    }
}

// MARK: - Delete, report, block

/// The "…" menu of a player, an activity or a comment.
struct ModerationMenu: View {
    let kind: ReportKind
    let targetId: UUID
    let playerId: UUID
    let playerName: String
    var isMine = false
    var delete: (() async throws -> Void)?

    private let social = SocialService.shared
    @State private var confirmingBlock = false
    @State private var confirmingDelete = false
    @State private var reported = false
    @State private var error: String?

    var body: some View {
        Menu {
            // An activity is only its author's to delete.
            if delete != nil, isMine || kind == .comment {
                Button("Supprimer", systemImage: "trash", role: .destructive) { confirmingDelete = true }
            }
            if !isMine {
                Menu("Signaler", systemImage: "exclamationmark.bubble") {
                    ForEach(ReportReason.allCases, id: \.self) { reason in
                        Button(reason.label) {
                            run {
                                try await social.report(kind, id: targetId, reason: reason)
                                reported = true
                            }
                        }
                    }
                }
                Button("Bloquer @\(playerName)", systemImage: "hand.raised", role: .destructive) { confirmingBlock = true }
            }
        } label: {
            Image(systemName: "ellipsis")
                .foregroundStyle(Color.textTertiary)
                .frame(width: 44, height: 44)
                .contentShape(Rectangle())
        }
        .accessibilityLabel("Plus d'actions")
        .alert("Bloquer @\(playerName) ?", isPresented: $confirmingBlock) {
            Button("Bloquer", role: .destructive) { run { try await social.block(playerId) } }
            Button("Annuler", role: .cancel) {}
        } message: {
            Text("Vous ne verrez plus ce que l'autre partage et vous ne vous suivrez plus. Cette personne n'est pas prévenue. Tu peux la débloquer dans les réglages.")
        }
        .alert(kind == .comment ? String(localized: "Supprimer ce commentaire ?") : String(localized: "Supprimer cette activité ?"), isPresented: $confirmingDelete) {
            Button("Supprimer", role: .destructive) { if let delete { run(delete) } }
            Button("Annuler", role: .cancel) {}
        }
        .alert("Merci, c'est signalé", isPresented: $reported) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Si tu ne veux plus voir cette personne, tu peux aussi la bloquer.")
        }
        .alert("Oups", isPresented: Binding(get: { error != nil }, set: { if !$0 { error = nil } })) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(error ?? "")
        }
    }

    private func run(_ action: @escaping () async throws -> Void) {
        Task {
            do {
                try await action()
            } catch {
                self.error = error.localizedDescription
            }
        }
    }
}

// MARK: - Blocked players

/// Replaces the page of a player you blocked.
struct BlockedPlayerNotice: View {
    let player: RemoteProfile
    @Binding var error: String?

    var body: some View {
        VStack(spacing: DS.Spacing.md) {
            Text("Tu as bloqué cette personne.")
                .font(DS.Typography.body)
                .foregroundStyle(Color.textSecondary)
            UnblockButton(player: player, error: $error)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, DS.Spacing.xl)
    }
}

private struct UnblockButton: View {
    let player: RemoteProfile
    @Binding var error: String?

    var body: some View {
        Button("Débloquer") {
            Task {
                do {
                    try await SocialService.shared.unblock(player.id)
                } catch {
                    self.error = error.localizedDescription
                }
            }
        }
        .font(DS.Typography.bodyMedium)
        .foregroundStyle(Color.accent)
        .buttonStyle(.borderless)
    }
}

/// Réglages › Joueurs bloqués.
struct BlockedPlayersView: View {
    private let social = SocialService.shared
    @State private var players: [RemoteProfile] = []
    @State private var error: String?

    var body: some View {
        List {
            ForEach(players.filter { social.blocked.contains($0.id) }) { player in
                HStack(spacing: DS.Spacing.sm) {
                    PlayerAvatar(name: player.username, size: 36)
                    Text(verbatim: "@\(player.username)")
                        .font(DS.Typography.bodyMedium)
                        .foregroundStyle(Color.textPrimary)
                    Spacer()
                    UnblockButton(player: player, error: $error)
                }
                .listRowBackground(Color.gbCard)
            }
        }
        .scrollContentBackground(.hidden)
        .background(Color.gbDark.ignoresSafeArea())
        .overlay {
            if social.blocked.isEmpty {
                EmptyState(icon: "hand.raised", title: String(localized: "Personne de bloqué"),
                           message: String(localized: "Les joueurs que tu bloques apparaissent ici."))
            }
        }
        .navigationTitle("Joueurs bloqués")
        .task {
            await social.loadFollowing()
            do {
                players = try await social.profiles(ids: social.blocked)
            } catch {
                self.error = AccountService.translate(error).localizedDescription
            }
        }
        .alert("Oups", isPresented: Binding(get: { error != nil }, set: { if !$0 { error = nil } })) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(error ?? "")
        }
    }
}
