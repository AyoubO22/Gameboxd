//
//  ShelfPosterView.swift
//  Gameboxd
//
//  The collection as one picture to share: the same bookcase as in the app, at the size of
//  a phone story (1080 × 1920).
//

import SwiftUI

/// Which games go on the poster, and where. Plain values, so it can be tested without drawing.
struct ShelfPosterLayout {
    static let size = CGSize(width: 500, height: 889)
    static let margin: CGFloat = 24
    static let header: CGFloat = 104
    static let footer: CGFloat = 44
    static let coverWidth: CGFloat = 130

    /// Up to three cases standing face out.
    let faceOut: [Game]
    /// Up to two rows of spines, each one narrow enough for the shelf.
    let spines: [[Game]]
    /// Games that don't fit.
    let hidden: Int

    /// The showcase first, then what's being played, then the best rated; the spines run from
    /// the best rated down, with the backlog and abandoned games last.
    init(games: [Game], favorites: [Game]) {
        let ranked = games.sorted { Self.rank($0) > Self.rank($1) }
        let playing = ranked.filter { $0.status == .playing }
        var seen = Set<UUID>()
        let front = (favorites + playing + ranked).filter { seen.insert($0.id).inserted }.prefix(3)
        faceOut = Array(front)
        let shown = Set(front.map(\.id))

        // Room for the last case of the row, which leans.
        let width = Self.size.width - Self.margin * 2 - 30
        var rows: [[Game]] = []
        var row: [Game] = []
        var used: CGFloat = 0
        for game in ranked where !shown.contains(game.id) {
            let spine = PlatformBand(platform: game.platform).spineWidth
            if used + spine > width {
                rows.append(row)
                row = []
                used = 0
                if rows.count == 2 { break }
            }
            row.append(game)
            used += spine
        }
        if !row.isEmpty { rows.append(row) }
        // Everything fits: share the spines out, rather than a full shelf over a near-empty one.
        let shelved = front.count + rows.reduce(0) { $0 + $1.count }
        if rows.count == 2, shelved == games.count {
            let all = rows[0] + rows[1]
            let half = (all.count + 1) / 2
            let shared = [Array(all[..<half]), Array(all[half...])]
            // Thin Switch cases on one side can leave the other too wide.
            let fits = shared.allSatisfy { row in
                row.reduce(CGFloat(0)) { $0 + PlatformBand(platform: $1.platform).spineWidth } <= width
            }
            if fits { rows = shared }
        }
        spines = rows
        hidden = games.count - shelved
    }

    private static func rank(_ game: Game) -> Double {
        let status: Double = switch game.status {
        case .platinum: 0.4
        case .completed: 0.3
        case .playing: 0.2
        case .wantToPlay, .none: 0
        case .shelved: -1
        }
        return game.rating + status
    }

    /// The height a row needs, plank included.
    static func rowHeight(tallest: CGFloat, seat: CGFloat) -> CGFloat {
        Shelf.headroom + tallest + seat + Shelf.plankFront
    }
}

struct ShelfPoster: View {
    let layout: ShelfPosterLayout
    let title: String
    let facts: String

    var body: some View {
        let faceOutHeight = layout.faceOut.map { faceHeight($0) }.max() ?? 0
        let spineHeights = layout.spines.map { row in row.map { PlatformBand(platform: $0.platform).caseHeight }.max() ?? 0 }
        let needed = ShelfPosterLayout.rowHeight(tallest: faceOutHeight, seat: Shelf.faceOutSeat)
            + spineHeights.reduce(0) { $0 + ShelfPosterLayout.rowHeight(tallest: $1, seat: Shelf.spineSeat) }
        let free = ShelfPosterLayout.size.height - ShelfPosterLayout.header - ShelfPosterLayout.footer - needed
        // What's left of the page is bare wall, shared between the shelves.
        let air = max(0, free / CGFloat(1 + layout.spines.count))

        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 34, weight: .bold))
                    .foregroundStyle(Color.textPrimary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
                Text(facts)
                    .font(.system(size: 17))
                    .foregroundStyle(Color.textSecondary)
            }
            .padding(.horizontal, ShelfPosterLayout.margin)
            .frame(width: ShelfPosterLayout.size.width, height: ShelfPosterLayout.header, alignment: .leading)

            bay(row: 0, tallest: faceOutHeight, seat: Shelf.faceOutSeat, air: air) {
                HStack(alignment: .bottom, spacing: Shelf.faceOutGap) {
                    ForEach(layout.faceOut) { FaceOutCase(game: $0, coverWidth: ShelfPosterLayout.coverWidth, onShelf: true) }
                }
            }
            ForEach(Array(layout.spines.enumerated()), id: \.offset) { index, games in
                bay(row: index + 1, tallest: spineHeights[index], seat: Shelf.spineSeat, air: air) {
                    HStack(alignment: .bottom, spacing: 0) {
                        ForEach(games) { game in
                            let leans = games.count > 1 && game.id == games.last?.id
                            GameSpine(game: game, lean: leans ? Shelf.lastCaseLean : 0)
                                .padding(.leading, leans ? Shelf.leanGap(games) : 0)
                        }
                    }
                }
            }

            HStack {
                Text(AppInfo.name).fontWeight(.semibold)
                Spacer()
                if layout.hidden > 0 {
                    Text("et \(layout.hidden) autre\(layout.hidden > 1 ? "s" : "") jeu\(layout.hidden > 1 ? "x" : "")")
                }
            }
            .font(.system(size: 15))
            .foregroundStyle(Color.textSecondary)
            .padding(.horizontal, ShelfPosterLayout.margin)
            .frame(height: ShelfPosterLayout.footer)
        }
        .frame(width: ShelfPosterLayout.size.width, height: ShelfPosterLayout.size.height, alignment: .top)
        .background(LinearGradient(colors: [Shelf.wallTop, Color.gbDark], startPoint: .top, endPoint: .bottom))
        .clipped()
        .environment(\.colorScheme, .dark)
    }

    private func bay<Cases: View>(row: Int, tallest: CGFloat, seat: CGFloat, air: CGFloat, @ViewBuilder cases: () -> Cases) -> some View {
        cases()
            .frame(height: tallest, alignment: .bottom)
            .padding(.horizontal, ShelfPosterLayout.margin)
            .padding(.top, Shelf.headroom + air)
            .padding(.bottom, seat)
            .frame(width: ShelfPosterLayout.size.width, alignment: .leading)
            .standingOnPlank()
            .overlay { ShelfLight(row: row) }
            .background { ShelfWall() }
    }

    private func faceHeight(_ game: Game) -> CGFloat {
        CaseFront(kind: PlatformBand(platform: game.platform).kind, mm: ShelfPosterLayout.coverWidth / 135).size.height
    }
}

/// Prepares the poster, shows it, shares it.
struct ShelfPosterView: View {
    @Environment(GameStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State private var poster: UIImage?
    @State private var failed = false
    /// Covers still loading.
    @State private var waiting = 0

    var body: some View {
        NavigationStack {
            VStack(spacing: DS.Spacing.lg) {
                if let poster {
                    Image(uiImage: poster)
                        .resizable()
                        .scaledToFit()
                        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.lg, style: .continuous))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .accessibilityLabel("Image de ton étagère")

                    let image = Image(uiImage: poster)
                    ShareLink(item: image, preview: SharePreview(title, image: image)) {
                        Label("Partager", systemImage: "square.and.arrow.up")
                            .font(DS.Typography.bodyMedium)
                            .foregroundStyle(Color.gbDark)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.glassProminent)
                    .tint(Color.accent)
                    .controlSize(.large)
                } else if failed {
                    EmptyState(icon: "photo", title: "L'image n'a pas pu être créée",
                               message: "Réessaie dans un moment.",
                               actionTitle: "Réessayer", actionIcon: "arrow.clockwise") {
                        failed = false
                        Task { await makePoster() }
                    }
                } else {
                    ProgressView("On range ton étagère…")
                        .foregroundStyle(Color.textSecondary)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
            .padding(DS.Spacing.md)
            .background(Color.gbDark.ignoresSafeArea())
            .navigationTitle("Ton étagère")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Fermer") { dismiss() }
                }
            }
            .task { await makePoster() }
        }
    }

    private var title: String {
        let name = store.userProfile.username.trimmingCharacters(in: .whitespaces)
        return name.isEmpty || name == UserProfile.defaultUsername || store.userProfile.needsUsernameSetup ? "Mon étagère" : "L'étagère de \(name)"
    }

    private var facts: String {
        let count = store.myGames.count
        var parts = ["\(count) jeu\(count > 1 ? "x" : "")"]
        if store.totalPlayTimeMinutes >= 60 { parts.append("\(store.totalPlayTimeFormatted) de jeu") }
        if store.averageRating > 0 {
            let average = Stars.average(store.averageRating)
            parts.append("\(average)/5 de moyenne")
        }
        return parts.joined(separator: " · ")
    }

    private func makePoster() async {
        let layout = ShelfPosterLayout(games: store.myGames, favorites: store.favoriteGames())
        await loadCovers(of: layout.faceOut + layout.spines.flatMap(\.self))
        guard !Task.isCancelled else { return }
        let renderer = ImageRenderer(content: ShelfPoster(layout: layout, title: title, facts: facts))
        renderer.scale = 1080 / ShelfPosterLayout.size.width
        renderer.isOpaque = true
        poster = renderer.uiImage
        failed = poster == nil
    }

    /// The renderer draws only what is already in memory. A cover that is slow to come doesn't
    /// hold the picture back for more than 12 seconds: its case is drawn with a printed title.
    private func loadCovers(of games: [Game]) async {
        waiting = games.count
        for game in games {
            Task {
                if let url = game.artURL {
                    _ = await ImageCache.shared.spineArt(for: url, kind: PlatformBand(platform: game.platform).kind)
                }
                waiting -= 1
            }
        }
        let deadline = ContinuousClock.now + .seconds(12)
        while waiting > 0, ContinuousClock.now < deadline, !Task.isCancelled {
            try? await Task.sleep(for: .milliseconds(50))
        }
    }
}
