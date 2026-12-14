//
//  LibraryView.swift
//  Gameboxd
//
//  Game collection view with filters and sorting
//

import SwiftUI
import TipKit

struct LibraryView: View {
    @Environment(GameStore.self) private var store
    @Environment(\.selectTab) private var selectTab
    @State private var selectedFilter: GameStatus = .playing
    @State private var showingStats = false
    @State private var sortOption: SortOption = .title
    @State private var viewStyle: ViewStyle = .shelf
    @Namespace private var shelfNamespace
    @State private var showingAdvancedFilters = false
    @State private var gameToDelete: Game? = nil
    @State private var showingDeleteConfirm = false
    @State private var showingComparison = false
    @State private var searchText = ""
    /// The shelf's status chips: nil shows every bay.
    @State private var shelfStatus: GameStatus? = nil
    
    // Advanced Filters
    @State private var selectedPlatform: String? = nil
    @State private var selectedGenre: String? = nil
    @State private var minimumRating: Int = 0
    @State private var selectedYear: String? = nil
    
    enum SortOption: String, CaseIterable {
        case title = "Titre"
        case rating = "Note"
        case recent = "Récent"
        case playtime = "Temps de jeu"
        case priority = "Priorité"
        case year = "Année"
    }
    
    enum ViewStyle: CaseIterable {
        case shelf, grid, list

        var label: String {
            switch self {
            case .shelf: return "Étagère"
            case .grid: return "Grille"
            case .list: return "Liste"
            }
        }

        var icon: String {
            switch self {
            case .shelf: return "books.vertical"
            case .grid: return "square.grid.2x2"
            case .list: return "list.bullet"
            }
        }
    }
    
    // Get unique platforms
    var availablePlatforms: [String] {
        Array(Set(store.myGames.map { $0.platform })).sorted()
    }
    
    // Get unique genres
    var availableGenres: [String] {
        Array(Set(store.myGames.flatMap { $0.genres })).sorted()
    }
    
    // Get unique years
    var availableYears: [String] {
        Array(Set(store.myGames.map { $0.releaseYear })).sorted(by: >)
    }
    
    // Active filters count
    var activeFiltersCount: Int {
        var count = 0
        if selectedPlatform != nil { count += 1 }
        if selectedGenre != nil { count += 1 }
        if minimumRating > 0 { count += 1 }
        if selectedYear != nil { count += 1 }
        return count
    }
    
    // Filtre dynamique des jeux
    var filteredGames: [Game] {
        filteredAndSorted(store.myGames.filter { $0.status == selectedFilter })
    }

    /// The shelf shows every status, grouped by plank; advanced filters and sort still apply.
    var shelfGames: [Game] {
        filteredAndSorted(store.myGames.filter { shelfStatus == nil || $0.status == shelfStatus })
    }

    private func filteredAndSorted(_ games: [Game]) -> [Game] {
        var filtered = games

        // Search your own games: title, developer, platform or genre.
        let query = searchText.trimmingCharacters(in: .whitespaces)
        if !query.isEmpty {
            filtered = filtered.filter { game in
                ([game.title, game.developer, game.platform] + game.genres)
                    .contains { $0.localizedStandardContains(query) }
            }
        }
        
        // Apply advanced filters
        if let platform = selectedPlatform {
            filtered = filtered.filter { $0.platform == platform }
        }
        
        if let genre = selectedGenre {
            filtered = filtered.filter { $0.genres.contains(genre) }
        }
        
        if minimumRating > 0 {
            filtered = filtered.filter { $0.rating >= minimumRating }
        }
        
        if let year = selectedYear {
            filtered = filtered.filter { $0.releaseYear == year }
        }
        
        // Apply sorting
        switch sortOption {
        case .title:
            return filtered.sorted { $0.title < $1.title }
        case .rating:
            return filtered.sorted { $0.rating > $1.rating }
        case .recent:
            return filtered.sorted { ($0.startedDate ?? .distantPast) > ($1.startedDate ?? .distantPast) }
        case .playtime:
            return filtered.sorted { $0.playTimeMinutes > $1.playTimeMinutes }
        case .priority:
            return filtered.sorted { $0.priority.sortOrder < $1.priority.sortOrder }
        case .year:
            return filtered.sorted { $0.releaseYear > $1.releaseYear }
        }
    }
    
    private var gameCountLabel: String {
        let count = viewStyle == .shelf ? shelfGames.count : filteredGames.count
        return "\(count) jeu\(count > 1 ? "x" : "")"
    }

    func clearAllFilters() {
        selectedPlatform = nil
        selectedGenre = nil
        minimumRating = 0
        selectedYear = nil
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Stats rapides (collapsible)
                if showingStats {
                    StatsHeaderView()
                        .transition(.move(edge: .top).combined(with: .opacity))
                }
                
                // Status chips under the title, one tap to a single bay (chip rows above
                // carousels in the Inspicado library: ChatGPT's GPT store, Google Play).
                if viewStyle == .shelf && !store.myGames.isEmpty {
                    StatusChipBar(selection: $shelfStatus) { store.gamesCount(for: $0) }
                }

                // Barre de filtres avec compteur (the shelf groups by status itself)
                if viewStyle != .shelf {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach([GameStatus.playing, GameStatus.wantToPlay, GameStatus.completed, GameStatus.platinum, GameStatus.shelved], id: \.self) { status in
                            FilterButton(
                                status: status,
                                count: store.gamesCount(for: status),
                                isSelected: selectedFilter == status
                            ) {
                                withAnimation(.spring(response: 0.3)) {
                                    selectedFilter = status
                                }
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 12)
                }
                }
                
                // Active Filters Pills
                if activeFiltersCount > 0 {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            if let platform = selectedPlatform {
                                FilterPill(label: platform, onRemove: { selectedPlatform = nil })
                            }
                            if let genre = selectedGenre {
                                FilterPill(label: genre, onRemove: { selectedGenre = nil })
                            }
                            if minimumRating > 0 {
                                FilterPill(label: "★ \(minimumRating)+", onRemove: { minimumRating = 0 })
                            }
                            if let year = selectedYear {
                                FilterPill(label: year, onRemove: { selectedYear = nil })
                            }

                            Button(action: clearAllFilters) {
                                Text("Tout effacer")
                                    .font(DS.Typography.caption)
                                    .foregroundStyle(DS.Colors.error)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 8)
                    }
                    .background(Color.gbDark)
                }
                
                // Grille de contenu
                ScrollView {
                    let games = viewStyle == .shelf ? shelfGames : filteredGames
                    let query = searchText.trimmingCharacters(in: .whitespaces)
                    if games.isEmpty && !query.isEmpty {
                        EmptyState(icon: "magnifyingglass", title: "Aucun jeu ne correspond à « \(query) »",
                                   message: "Il n'est pas encore sur ton étagère.",
                                   actionTitle: "Le chercher", action: { selectTab(2) })
                            .frame(minHeight: 420)
                    } else if games.isEmpty && viewStyle == .shelf {
                        EmptyState(icon: "books.vertical", title: "Ton étagère est vide", message: "Ajoute un jeu pour poser ta première boîte.",
                                   actionTitle: "Ajouter un jeu", actionIcon: "plus", action: { selectTab(2) })
                            .frame(minHeight: 420)
                    } else if viewStyle == .shelf {
                        // The hint sits under the first plank, pointing up at the cases instead of
                        // covering them (coach marks in the Inspicado library: TikTok's hand over
                        // the content, YouTube's small pointing bubble).
                        ShelfLibrary(games: games, namespace: shelfNamespace,
                                     firstBayHint: AnyView(CoachMark(tip: ShelfTip(), icon: "hand.tap.fill",
                                                                     title: "Touche un boîtier",
                                                                     subtitle: "Reste appuyé pour les raccourcis",
                                                                     pointsDown: false))) { game in
                            GameContextMenu(game: game) { g in
                                gameToDelete = g
                                showingDeleteConfirm = true
                            }
                        }
                        .padding(.top, DS.Spacing.xs)
                        .padding(.bottom, 110)
                    } else if games.isEmpty {
                        EmptyStateView(status: selectedFilter)
                    } else {
                        if viewStyle == .grid {
                            LazyVGrid(columns: [GridItem(.adaptive(minimum: 150), spacing: DS.Spacing.sm)], spacing: DS.Spacing.md) {
                                ForEach(games) { game in
                                    NavigationLink {
                                        GameDetailView(game: game)
                                            .navigationTransition(.zoom(sourceID: game.id, in: shelfNamespace))
                                    } label: {
                                        GameCard(game: game)
                                    }
                                    .buttonStyle(PressableCardStyle())
                                    .matchedTransitionSource(id: game.id, in: shelfNamespace)
                                    .contextMenu {
                                        GameContextMenu(game: game) { g in
                                            gameToDelete = g
                                            showingDeleteConfirm = true
                                        }
                                    }
                                }
                            }
                            .padding()
                        } else {
                            LazyVStack(spacing: 0) {
                                ForEach(games) { game in
                                    NavigationLink {
                                        GameDetailView(game: game)
                                            .navigationTransition(.zoom(sourceID: game.id, in: shelfNamespace))
                                    } label: {
                                        GameListRow(game: game)
                                    }
                                    .buttonStyle(PressableCardStyle())
                                    .matchedTransitionSource(id: game.id, in: shelfNamespace)
                                    .contextMenu {
                                        GameContextMenu(game: game) { g in
                                            gameToDelete = g
                                            showingDeleteConfirm = true
                                        }
                                    }
                                }
                            }
                            .padding()
                        }
                    }
                }
            }
            .navigationTitle("Ma collection")
            .searchable(text: $searchText, prompt: "Chercher dans ta collection")
            .navigationBarTitleDisplayMode(.large)
            .background(
                LinearGradient(colors: [Shelf.wallTop, Color.gbDark], startPoint: .top, endPoint: .center)
                    .ignoresSafeArea()
            )
            .navigationSubtitle(gameCountLabel)
            // Display, sort and filters live in the glass toolbar instead of a row of
            // hand-made buttons above the covers.
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    // One control for display, sort and filters (was two buttons side by side).
                    Menu {
                        Button { showingAdvancedFilters = true } label: {
                            Label(activeFiltersCount > 0 ? "Filtres (\(activeFiltersCount) actifs)" : "Filtres…",
                                  systemImage: "line.3.horizontal.decrease")
                        }

                        Picker("Affichage", selection: $viewStyle.animation(.snappy)) {
                            ForEach(ViewStyle.allCases, id: \.self) { style in
                                Label(style.label, systemImage: style.icon).tag(style)
                            }
                        }
                        .pickerStyle(.inline)

                        Picker(selection: $sortOption) {
                            ForEach(SortOption.allCases, id: \.self) { option in
                                Text(option.rawValue).tag(option)
                            }
                        } label: {
                            Label("Trier par", systemImage: "arrow.up.arrow.down")
                        }
                        .pickerStyle(.menu)

                        Divider()

                        Button {
                            withAnimation(.spring(response: 0.3)) { showingStats.toggle() }
                        } label: {
                            Label(showingStats ? "Masquer les statistiques" : "Afficher les statistiques",
                                  systemImage: "chart.bar")
                        }

                        Button { showingComparison = true } label: {
                            Label("Comparer deux jeux", systemImage: "arrow.left.arrow.right")
                        }
                        .disabled(store.myGames.count < 2)
                    } label: {
                        Image(systemName: "slider.horizontal.3")
                            .foregroundStyle(activeFiltersCount > 0 ? Color.accent : Color.textPrimary)
                    }
                    .accessibilityLabel(activeFiltersCount > 0 ? "Affichage, tri et filtres, \(activeFiltersCount) actifs" : "Affichage, tri et filtres")
                }
            }
            .sheet(isPresented: $showingComparison) {
                GameComparisonView()
            }
            .sheet(isPresented: $showingAdvancedFilters) {
                AdvancedFiltersSheet(
                    selectedPlatform: $selectedPlatform,
                    selectedGenre: $selectedGenre,
                    minimumRating: $minimumRating,
                    selectedYear: $selectedYear,
                    availablePlatforms: availablePlatforms,
                    availableGenres: availableGenres,
                    availableYears: Array(availableYears)
                )
            }
            .alert("Supprimer ce jeu ?", isPresented: $showingDeleteConfirm) {
                Button("Annuler", role: .cancel) { gameToDelete = nil }
                Button("Supprimer", role: .destructive) {
                    if let game = gameToDelete {
                        store.deleteGame(game)
                    }
                    gameToDelete = nil
                }
            } message: {
                Text("\(gameToDelete?.title ?? "Ce jeu") sera définitivement supprimé de ta bibliothèque.")
            }
        }
    }
}

// MARK: - Filter Pill
struct FilterPill: View {
    let label: String
    let onRemove: () -> Void

    var body: some View {
        TagPill(label: label, isSelected: true, onRemove: onRemove)
    }
}

// MARK: - Advanced Filters Sheet
struct AdvancedFiltersSheet: View {
    @Environment(\.dismiss) var dismiss
    @Binding var selectedPlatform: String?
    @Binding var selectedGenre: String?
    @Binding var minimumRating: Int
    @Binding var selectedYear: String?
    
    let availablePlatforms: [String]
    let availableGenres: [String]
    let availableYears: [String]
    
    var body: some View {
        NavigationStack {
            List {
                // Platform Filter
                Section("Plateforme") {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            FilterChip(label: "Toutes", isSelected: selectedPlatform == nil) {
                                selectedPlatform = nil
                            }
                            ForEach(availablePlatforms, id: \.self) { platform in
                                FilterChip(label: platform, isSelected: selectedPlatform == platform) {
                                    selectedPlatform = platform
                                }
                            }
                        }
                    }
                    .listRowBackground(Color.clear)
                }
                
                // Genre Filter
                Section("Genre") {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            FilterChip(label: "Tous", isSelected: selectedGenre == nil) {
                                selectedGenre = nil
                            }
                            ForEach(availableGenres, id: \.self) { genre in
                                FilterChip(label: genre, isSelected: selectedGenre == genre) {
                                    selectedGenre = genre
                                }
                            }
                        }
                    }
                    .listRowBackground(Color.clear)
                }
                
                // Rating Filter
                Section("Note minimale") {
                    HStack {
                        ForEach(0...5, id: \.self) { rating in
                            Button(action: { minimumRating = rating }) {
                                VStack(spacing: 4) {
                                    if rating == 0 {
                                        Image(systemName: "star.slash")
                                            .font(DS.Typography.title)
                                    } else {
                                        HStack(spacing: 1) {
                                            ForEach(1...rating, id: \.self) { _ in
                                                Image(systemName: "star.fill")
                                                    .font(DS.Typography.micro)
                                            }
                                        }
                                    }
                                    Text(rating == 0 ? "Tous" : "\(rating)+")
                                        .font(DS.Typography.micro)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, DS.Spacing.xs)
                                .background(minimumRating == rating ? Color.accent : Color.gbCard)
                                .foregroundStyle(minimumRating == rating ? Color.gbDark : Color.textSecondary)
                                .clipShape(RoundedRectangle(cornerRadius: DS.Radius.sm, style: .continuous))
                                .overlay(
                                    RoundedRectangle(cornerRadius: DS.Radius.sm, style: .continuous)
                                        .stroke(minimumRating == rating ? Color.clear : Color.gbBorder, lineWidth: 1)
                                )
                            }
                        }
                    }
                    .listRowBackground(Color.clear)
                }
                
                // Year Filter
                Section("Année de sortie") {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            FilterChip(label: "Toutes", isSelected: selectedYear == nil) {
                                selectedYear = nil
                            }
                            ForEach(availableYears, id: \.self) { year in
                                FilterChip(label: year, isSelected: selectedYear == year) {
                                    selectedYear = year
                                }
                            }
                        }
                    }
                    .listRowBackground(Color.clear)
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.gbDark)
            .navigationTitle("Filtres avancés")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Réinitialiser") {
                        selectedPlatform = nil
                        selectedGenre = nil
                        minimumRating = 0
                        selectedYear = nil
                    }
                    .foregroundStyle(DS.Colors.error)
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Appliquer") { dismiss() }
                        .foregroundStyle(Color.accent)
                        .fontWeight(.semibold)
                }
            }
        }
    }
}

struct FilterChip: View {
    let label: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            TagPill(label: label, isSelected: isSelected)
        }
    }
}

// MARK: - Filter Button
struct FilterButton: View {
    let status: GameStatus
    let count: Int
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: status.icon)
                    .font(DS.Typography.caption)

                Text(status.rawValue)
                    .font(DS.Typography.bodyMedium)

                if count > 0 {
                    Text("\(count)")
                        .font(DS.Typography.label)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(isSelected ? status.color.opacity(0.3) : Color.gbSurface2)
                        .clipShape(Capsule())
                }
            }
            .foregroundStyle(isSelected ? status.color : Color.textSecondary)
            .padding(.vertical, DS.Spacing.xs)
            .padding(.horizontal, DS.Spacing.sm)
            .background(isSelected ? status.color.opacity(0.16) : Color.gbCard)
            .clipShape(Capsule())
            .overlay(
                Capsule().stroke(isSelected ? status.color.opacity(0.4) : Color.gbBorder, lineWidth: 1)
            )
        }
        .accessibilityLabel("\(status.rawValue), \(count) jeux")
    }
}

// MARK: - Status chips

/// "Tout · En cours 3 · À jouer 10 …": glass capsules, the selected one lit with the
/// accent gradient and sliding from chip to chip.
struct StatusChipBar: View {
    @Binding var selection: GameStatus?
    let count: (GameStatus) -> Int
    @Namespace private var chips

    private let statuses: [GameStatus] = [.playing, .wantToPlay, .completed, .platinum, .shelved]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: DS.Spacing.xs) {
                chip(nil, label: "Tout", icon: "square.stack.3d.up.fill")
                ForEach(statuses, id: \.self) { status in
                    if count(status) > 0 {
                        chip(status, label: status.rawValue, icon: status.icon, count: count(status))
                    }
                }
            }
            .padding(.horizontal)
            .padding(.vertical, DS.Spacing.xs)
        }
        .sensoryFeedback(.selection, trigger: selection)
    }

    private func chip(_ status: GameStatus?, label: String, icon: String, count: Int? = nil) -> some View {
        let selected = selection == status
        return Button {
            withAnimation(DS.Motion.snappy) { selection = status }
        } label: {
            HStack(spacing: 6) {
                Image(systemName: icon).font(DS.Typography.caption)
                Text(label).font(DS.Typography.bodyMedium)
                if let count {
                    Text("\(count)")
                        .font(DS.Typography.label.monospacedDigit())
                        .opacity(0.7)
                }
            }
            .foregroundStyle(selected ? Color.gbDark : Color.textPrimary)
            .padding(.horizontal, DS.Spacing.sm)
            .padding(.vertical, DS.Spacing.xs)
            .background {
                if selected {
                    Capsule().fill(LinearGradient.accentSheen)
                        .matchedGeometryEffect(id: "chip", in: chips)
                        .shadow(color: .accent.opacity(0.45), radius: 10, y: 2)
                }
            }
            .glassEffect(selected ? .identity : .regular, in: Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(count.map { "\(label), \($0) jeux" } ?? label)
        .accessibilityAddTraits(selected ? .isSelected : [])
    }
}

// MARK: - Coach mark

/// A first-launch hint that floats over what it explains: a small glass bubble with a
/// gesture icon and a pointer, instead of a banner pushing the content around. TipKit still
/// decides when it shows (once) and remembers when it's closed.
struct CoachMark<T: Tip>: View {
    let tip: T
    let icon: String
    let title: String
    let subtitle: String
    /// Where the pointer goes: under the bubble (the thing is below) or above it.
    var pointsDown = true
    @State private var isShown = false

    var body: some View {
        Group {
            if isShown {
                VStack(spacing: 0) {
                    if !pointsDown { pointer(rotated: true) }
                    HStack(spacing: DS.Spacing.sm) {
                        Image(systemName: icon)
                            .font(DS.Typography.title3)
                            .foregroundStyle(Color.accent)
                            .symbolEffect(.breathe.pulse, isActive: isShown)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(title)
                                .font(DS.Typography.bodyMedium)
                                .foregroundStyle(Color.textPrimary)
                            Text(subtitle)
                                .font(DS.Typography.caption)
                                .foregroundStyle(Color.textSecondary)
                        }
                        Button {
                            tip.invalidate(reason: .tipClosed)
                        } label: {
                            Image(systemName: "xmark")
                                .font(DS.Typography.caption.weight(.bold))
                                .foregroundStyle(Color.textSecondary)
                                .frame(width: 28, height: 28)
                        }
                        .accessibilityLabel("Fermer l'astuce")
                    }
                    .padding(.leading, DS.Spacing.md)
                    .padding(.trailing, DS.Spacing.xs)
                    .padding(.vertical, DS.Spacing.sm)
                    .glassEffect(.regular, in: Capsule())
                    if pointsDown { pointer(rotated: false) }
                }
                .shadow(color: .black.opacity(0.4), radius: 16, y: 8)
                .transition(.scale(scale: 0.85, anchor: pointsDown ? .bottom : .top).combined(with: .opacity))
            }
        }
        .animation(DS.Motion.lively, value: isShown)
        .task {
            for await shouldDisplay in tip.shouldDisplayUpdates {
                isShown = shouldDisplay
            }
        }
    }

    private func pointer(rotated: Bool) -> some View {
        Image(systemName: "arrowtriangle.down.fill")
            .font(.system(size: 12))
            .foregroundStyle(.ultraThinMaterial)
            .rotationEffect(.degrees(rotated ? 180 : 0))
            .offset(y: rotated ? 2 : -2)
            .accessibilityHidden(true)
    }
}

// MARK: - Game List Row
struct GameListRow: View {
    let game: Game
    @Environment(GameStore.self) private var store
    
    var body: some View {
        HStack(spacing: DS.Spacing.sm) {
            // Cover
            Group {
                if let url = game.artURL {
                    CachedAsyncImage(url: url) { image in
                        image.resizable().aspectRatio(contentMode: .fill)
                    } placeholder: {
                        Rectangle().fill(game.coverColor.gradient)
                    }
                } else {
                    Rectangle().fill(game.coverColor.gradient)
                }
            }
            .frame(width: 40, height: 54)
            .clipShape(RoundedRectangle(cornerRadius: 4, style: .continuous))
            .shadow(color: .black.opacity(0.4), radius: 3, y: 2)

            // Info
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(game.title)
                        .font(DS.Typography.headline)
                        .foregroundStyle(Color.textPrimary)
                        .lineLimit(1)

                    if game.isFavorite {
                        Image(systemName: "heart.fill")
                            .font(DS.Typography.caption)
                            .foregroundStyle(DS.Colors.error)
                    }
                }

                Text(game.developer)
                    .font(DS.Typography.caption)
                    .foregroundStyle(Color.textSecondary)

                HStack(spacing: 8) {
                    // Rating
                    if game.rating > 0 {
                        HStack(spacing: 2) {
                            ForEach(1...5, id: \.self) { star in
                                Image(systemName: "star.fill")
                                    .foregroundStyle(star <= game.rating ? DS.Colors.warning : Color.surfaceSecondary)
                            }
                        }
                        .font(.system(size: 9))
                        .accessibilityLabel("\(game.rating) étoiles sur 5")
                    }

                    // Play time
                    if game.playTimeMinutes > 0 {
                        Text(game.formattedPlayTime)
                            .font(DS.Typography.label)
                            .foregroundStyle(Color.textTertiary)
                    }

                    // Completion
                    if game.completionPercentage > 0 {
                        Text("\(game.completionPercentage)%")
                            .font(DS.Typography.label)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.accent.opacity(0.16))
                            .foregroundStyle(Color.accent)
                            .clipShape(Capsule())
                    }
                }

                // Mood tags
                if !game.moodTags.isEmpty {
                    HStack(spacing: 4) {
                        ForEach(game.moodTags.prefix(3), id: \.self) { tag in
                            Image(systemName: tag.icon)
                                .font(DS.Typography.micro)
                                .foregroundStyle(tag.color)
                        }
                    }
                }
            }

            Spacer()

            // Priority indicator for backlog
            if game.status == .wantToPlay {
                Circle()
                    .fill(game.priority.color)
                    .frame(width: 10, height: 10)
            }

            Image(systemName: "chevron.right")
                .font(DS.Typography.caption)
                .foregroundStyle(Color.textTertiary)
        }
        .padding(.vertical, DS.Spacing.sm)
        .overlay(alignment: .bottom) {
            Rectangle().fill(Color.gbBorder).frame(height: 0.5).padding(.leading, 52)
        }
        .contentShape(Rectangle())
    }
}

// MARK: - Game Context Menu
struct GameContextMenu: View {
    let game: Game
    @Environment(GameStore.self) private var store
    var onDelete: ((Game) -> Void)? = nil
    
    var body: some View {
        Group {
            // Quick status change
            Menu("Changer le statut") {
                ForEach(GameStatus.allCases.filter { $0 != .none }, id: \.self) { status in
                    Button(action: {
                        var updatedGame = game
                        updatedGame.status = status
                        if status == .completed || status == .platinum {
                            updatedGame.completedDate = Date()
                        }
                        store.updateGame(updatedGame)
                    }) {
                        Label(status.rawValue, systemImage: status.icon)
                    }
                }
            }
            
            // Favorite toggle
            Button(action: {
                store.toggleFavorite(game)
            }) {
                Label(game.isFavorite ? "Retirer des favoris" : "Ajouter aux favoris",
                      systemImage: game.isFavorite ? "heart.slash" : "heart")
            }
            
            // Add to list
            Menu("Ajouter à une liste") {
                ForEach(store.gameLists) { list in
                    Button(action: {
                        store.addGameToList(game, list: list)
                    }) {
                        Label(list.name, systemImage: list.iconName)
                    }
                }
            }
            
            Divider()
            
            // Delete
            Button(role: .destructive, action: {
                onDelete?(game)
            }) {
                Label("Supprimer", systemImage: "trash")
            }
        }
    }
}

// Vue des statistiques
struct StatsHeaderView: View {
    @Environment(GameStore.self) private var store

    var body: some View {
        HStack(spacing: DS.Spacing.xs) {
            MetricCard(value: "\(store.totalGames)", label: "Jeux", icon: "gamecontroller.fill", tint: GameStatus.completed.color, compact: true)
            MetricCard(value: store.totalPlayTimeFormatted, label: "Joué", icon: "clock.fill", tint: DS.Colors.warning, compact: true)
            MetricCard(value: String(format: "%.1f", store.averageRating), label: "Moyenne", icon: "star.fill", tint: .accent, compact: true)
            MetricCard(value: "\(store.gamesCount(for: .completed) + store.gamesCount(for: .platinum))", label: "Finis", icon: "checkmark.circle.fill", tint: DS.Colors.warning, compact: true)
        }
        .padding(DS.Spacing.md)
        .background(Color.gbDark)
    }
}

// Vue pour l'état vide
struct EmptyStateView: View {
    let status: GameStatus

    var body: some View {
        EmptyState(icon: status.icon, title: "Aucun jeu dans « \(status.rawValue) »", message: emptyMessage)
            .frame(height: 300)
    }

    var emptyMessage: String {
        switch status {
        case .playing:
            return "Lance-toi dans une nouvelle aventure !"
        case .wantToPlay:
            return "Ajoute des jeux depuis la recherche"
        case .completed:
            return "Termine des jeux pour les voir ici"
        case .platinum:
            return "Les jeux platinés apparaîtront ici"
        case .shelved:
            return "Les jeux abandonnés seront ici"
        case .none:
            return ""
        }
    }
}

// MARK: - Preview
#Preview {
    LibraryView()
        .environment(GameStore())
}