//
//  DiaryView.swift
//  Gameboxd
//
//  Game diary for logging play sessions
//

import SwiftUI

struct DiaryView: View {
    @Environment(GameStore.self) private var store
    @State private var showingAddSession = false
    @State private var selectedDate = Date()
    @State private var viewMode: DiaryViewMode = .list
    
    enum DiaryViewMode: String, CaseIterable {
        case list = "Liste"
        case calendar = "Calendrier"
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // View Mode Picker
                PillSegmentedControl(options: DiaryViewMode.allCases, selection: $viewMode) { $0.rawValue }
                    .padding()
                    .background(Color.gbDark)

                SteamSuggestionsBanner()

                if viewMode == .list {
                    DiaryListView(showingAddSession: $showingAddSession)
                } else {
                    DiaryCalendarView(selectedDate: $selectedDate)
                }
            }
            .background(Color.gbDark.ignoresSafeArea())
            .navigationTitle("Journal")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddSession = true }) {
                        Image(systemName: "plus.circle.fill")
                            .foregroundStyle(Color.accent)
                    }
                    .accessibilityLabel("Ajouter une session")
                }
            }
            .sheet(isPresented: $showingAddSession) {
                AddPlaySessionView()
            }
        }
    }
}

// MARK: - Diary List View
/// Sessions grouped by month, newest first, filterable by the game's status.
struct DiaryListView: View {
    @Environment(GameStore.self) private var store
    @Binding var showingAddSession: Bool
    @State private var filter: GameStatus?

    private static let filters: [GameStatus?] = [nil, .playing, .completed, .wantToPlay]

    var body: some View {
        if store.playSessions.isEmpty {
            EmptyDiaryView(action: { showingAddSession = true })
        } else {
            let statusById = Dictionary(store.myGames.map { ($0.id, $0.status) }, uniquingKeysWith: { first, _ in first })
            let sessions = store.playSessions
                .filter { filter == nil || statusById[$0.gameId] == filter }
                .sorted { $0.date > $1.date }
            let calendar = Calendar.current
            let byMonth = Dictionary(grouping: sessions) { calendar.dateInterval(of: .month, for: $0.date)?.start ?? $0.date }

            ScrollView {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: DS.Spacing.xs) {
                        ForEach(Self.filters, id: \.self) { status in
                            Button { filter = status } label: {
                                Text(status?.rawValue ?? "Tout")
                                    .font(DS.Typography.captionMedium)
                                    .padding(.horizontal, DS.Spacing.sm)
                                    .padding(.vertical, 6)
                                    .background(filter == status ? Color.textPrimary : Color.surfacePrimary, in: Capsule())
                                    .foregroundStyle(filter == status ? Color.gbDark : Color.textSecondary)
                            }
                            .buttonStyle(.plain)
                            .accessibilityAddTraits(filter == status ? .isSelected : [])
                        }
                    }
                    .padding(.horizontal)
                }

                LazyVStack(alignment: .leading, spacing: 0, pinnedViews: .sectionHeaders) {
                    ForEach(byMonth.keys.sorted(by: >), id: \.self) { month in
                        Section {
                            ForEach(byMonth[month, default: []]) { session in
                                PlaySessionCard(session: session, status: statusById[session.gameId])
                            }
                        } header: {
                            DiaryMonthHeader(month: month)
                        }
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}

// MARK: - Month Header
struct DiaryMonthHeader: View {
    let month: Date

    var body: some View {
        Text(month.monthTitle.uppercased(with: .app))
            .font(DS.Typography.overline)
            .tracking(1.2)
            .foregroundStyle(Color.textTertiary)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.top, DS.Spacing.lg)
            .padding(.bottom, DS.Spacing.xs)
            .background(Color.gbDark)
            .accessibilityAddTraits(.isHeader)
    }
}

// MARK: - Play Session Row
struct PlaySessionCard: View {
    let session: PlaySession
    var status: GameStatus?
    @State private var showingDetail = false

    private var dateLabel: String {
        Calendar.current.isDateInToday(session.date)
            ? "Aujourd'hui"
            : session.date.formatted(.dateTime.day().month(.abbreviated).locale(.app))
    }

    var body: some View {
        Button(action: { showingDetail = true }) {
            HStack(alignment: .top, spacing: DS.Spacing.sm) {
                Group {
                    if let coverURL = session.gameCoverURL, let url = URL(string: coverURL) {
                        CachedAsyncImage(url: url) { image in
                            image.resizable().aspectRatio(contentMode: .fill)
                        } placeholder: {
                            Rectangle().fill(session.gameCoverColor.gradient)
                        }
                    } else {
                        Rectangle().fill(session.gameCoverColor.gradient)
                    }
                }
                .frame(width: 40, height: 54)
                .clipShape(RoundedRectangle(cornerRadius: 4, style: .continuous))
                .shadow(color: .black.opacity(0.4), radius: 3, y: 2)

                VStack(alignment: .leading, spacing: 6) {
                    HStack(alignment: .firstTextBaseline) {
                        Text(session.gameTitle)
                            .font(DS.Typography.headline)
                            .foregroundStyle(Color.textPrimary)
                            .lineLimit(1)
                        Spacer()
                        Text(dateLabel)
                            .font(DS.Typography.caption)
                            .foregroundStyle(Color.textTertiary)
                    }

                    HStack(spacing: DS.Spacing.xs) {
                        if let status, status != .none {
                            HStack(spacing: 5) {
                                Circle().fill(status.color).frame(width: 6, height: 6)
                                Text(status.rawValue)
                            }
                        }
                        if session.duration > 0 {
                            Text(session.formattedDuration)
                        }
                        if let rating = session.rating, rating > 0 {
                            HStack(spacing: 2) {
                                ForEach(1...5, id: \.self) { star in
                                    Image(systemName: "star.fill")
                                        .foregroundStyle(star <= rating ? DS.Colors.warning : Color.surfaceSecondary)
                                }
                            }
                            .font(.system(size: 9))
                            .accessibilityLabel("\(rating) étoiles sur 5")
                        }
                    }
                    .font(DS.Typography.caption)
                    .foregroundStyle(Color.textSecondary)
                }
            }
            .padding(.vertical, DS.Spacing.sm)
            .overlay(alignment: .bottom) {
                Rectangle().fill(Color.gbBorder).frame(height: 0.5).padding(.leading, 52)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .sheet(isPresented: $showingDetail) {
            PlaySessionDetailView(session: session)
        }
    }
}

// MARK: - Play Session Detail View
struct PlaySessionDetailView: View {
    let session: PlaySession
    @Environment(GameStore.self) private var store
    @Environment(\.dismiss) var dismiss
    @State private var showingSpoiler = false
    @State private var showingDeleteConfirmation = false
    
    var game: Game? {
        store.myGames.first { $0.id == session.gameId }
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Game Header
                    HStack(spacing: 16) {
                        Group {
                            if let coverURL = session.gameCoverURL, let url = URL(string: coverURL) {
                                CachedAsyncImage(url: url) { image in
                                    image.resizable().aspectRatio(contentMode: .fill)
                                } placeholder: {
                                    Rectangle().fill(session.gameCoverColor.gradient)
                                }
                            } else {
                                Rectangle()
                                    .fill(session.gameCoverColor.gradient)
                                    .overlay(
                                        Image(systemName: "gamecontroller.fill")
                                            .foregroundStyle(Color.textTertiary)
                                    )
                            }
                        }
                        .frame(width: 80, height: 105)
                        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous)
                                .stroke(Color.gbBorder, lineWidth: 1)
                        )

                        VStack(alignment: .leading, spacing: 8) {
                            Text(session.gameTitle)
                                .font(DS.Typography.title)
                                .foregroundStyle(Color.textPrimary)

                            if let game = game {
                                Text(game.platform)
                                    .font(DS.Typography.body)
                                    .foregroundStyle(Color.textSecondary)
                            }
                        }

                        Spacer()
                    }
                    .cardStyle()

                    // Session Info
                    VStack(spacing: 16) {
                        // Date & Time
                        SessionDetailRow(
                            icon: "calendar",
                            title: "Date",
                            value: session.date.formatted(Date.FormatStyle(date: .long, time: .shortened, locale: .app))
                        )

                        Divider().overlay(Color.gbBorder)

                        // Duration
                        SessionDetailRow(
                            icon: "clock.fill",
                            title: "Durée",
                            value: session.formattedDuration
                        )

                        // Mood
                        if let mood = session.mood {
                            Divider().overlay(Color.gbBorder)

                            HStack {
                                Image(systemName: "face.smiling")
                                    .foregroundStyle(Color.accent)
                                    .frame(width: 24)

                                Text("Ressenti")
                                    .foregroundStyle(Color.textSecondary)

                                Spacer()

                                TagPill(label: mood.rawValue, icon: mood.icon, isSelected: true, tint: mood.color)
                            }
                        }

                        // Rating
                        if let rating = session.rating, rating > 0 {
                            Divider().overlay(Color.gbBorder)

                            HStack {
                                Image(systemName: "star.fill")
                                    .foregroundStyle(Color.accent)
                                    .frame(width: 24)

                                Text("Note")
                                    .foregroundStyle(Color.textSecondary)

                                Spacer()

                                HStack(spacing: 2) {
                                    ForEach(1...rating, id: \.self) { _ in
                                        Image(systemName: "star.fill")
                                            .font(DS.Typography.caption)
                                    }
                                    if rating < 5 {
                                    ForEach(rating..<5, id: \.self) { _ in
                                        Image(systemName: "star")
                                            .font(DS.Typography.caption)
                                    }
                                    }
                                }
                                .foregroundStyle(Color.accent)
                            }
                        }
                    }
                    .cardStyle()

                    // Notes Section
                    if !session.notes.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Image(systemName: "note.text")
                                    .foregroundStyle(Color.accent)
                                Text("Notes")
                                    .font(DS.Typography.headline)
                                    .foregroundStyle(Color.textPrimary)

                                if session.isSpoiler {
                                    Text("SPOILER")
                                        .font(DS.Typography.label)
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 4)
                                        .background(DS.Colors.warning)
                                        .foregroundStyle(Color.gbDark)
                                        .clipShape(Capsule())
                                }

                                Spacer()
                            }

                            if session.isSpoiler && !showingSpoiler {
                                Button(action: { showingSpoiler = true }) {
                                    HStack {
                                        Image(systemName: "eye.slash.fill")
                                        Text("Cliquer pour révéler le contenu")
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(DS.Colors.warning.opacity(0.16))
                                    .foregroundStyle(DS.Colors.warning)
                                    .clipShape(RoundedRectangle(cornerRadius: DS.Radius.sm, style: .continuous))
                                }
                            } else {
                                Text(session.notes)
                                    .font(DS.Typography.body)
                                    .foregroundStyle(Color.textPrimary)
                            }
                        }
                        .cardStyle()
                    }

                    // Delete Button
                    Button(action: { showingDeleteConfirmation = true }) {
                        HStack {
                            Image(systemName: "trash")
                            Text("Supprimer cette session")
                        }
                        .font(DS.Typography.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .foregroundStyle(DS.Colors.error)
                        .contentShape(Rectangle())
                    }
                }
                .padding()
            }
            .background(Color.gbDark.ignoresSafeArea())
            .navigationTitle("Détails de la session")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Fermer") { dismiss() }
                        .foregroundStyle(Color.accent)
                }
            }
            .alert("Supprimer cette session ?", isPresented: $showingDeleteConfirmation) {
                Button("Annuler", role: .cancel) {}
                Button("Supprimer", role: .destructive) {
                    store.deletePlaySession(session)
                    dismiss()
                }
            }
        }
    }
}

struct SessionDetailRow: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(Color.accent)
                .frame(width: 24)

            Text(title)
                .foregroundStyle(Color.textSecondary)

            Spacer()

            Text(value)
                .foregroundStyle(Color.textPrimary)
                .fontWeight(.medium)
        }
    }
}

// MARK: - Calendar View
struct DiaryCalendarView: View {
    @Environment(GameStore.self) private var store
    @Binding var selectedDate: Date
    @State private var currentMonth = Date()
    
    var sessionsForSelectedDate: [PlaySession] {
        store.sessionsForDate(selectedDate)
    }
    
    // Get all dates that have sessions
    var datesWithSessions: Set<Date> {
        let calendar = Calendar.current
        return Set(store.playSessions.map { calendar.startOfDay(for: $0.date) })
    }
    
    var body: some View {
        let sessionDates = datesWithSessions
        let selectedSessions = sessionsForSelectedDate
        ScrollView {
            VStack(spacing: 16) {
                // Custom Calendar with dots
                CustomCalendarView(
                    selectedDate: $selectedDate,
                    currentMonth: $currentMonth,
                    datesWithSessions: sessionDates
                )
                .cardStyle()
                .padding(.horizontal)

                // Sessions for selected date
                if selectedSessions.isEmpty {
                    EmptyState(icon: "calendar.badge.exclamationmark", title: "Aucune session ce jour")
                        .frame(height: 150)
                } else {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("\(selectedSessions.count) session(s)")
                            .font(DS.Typography.headline)
                            .foregroundStyle(Color.textPrimary)
                            .padding(.horizontal)

                        LazyVStack(spacing: 12) {
                            ForEach(selectedSessions) { session in
                                PlaySessionCard(session: session)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
            .padding(.bottom)
        }
    }
}

// MARK: - Custom Calendar with Dots
struct CustomCalendarView: View {
    @Binding var selectedDate: Date
    @Binding var currentMonth: Date
    let datesWithSessions: Set<Date>
    
    private let calendar = Calendar.current
    private let daysOfWeek = ["Lun", "Mar", "Mer", "Jeu", "Ven", "Sam", "Dim"]
    
    var monthTitle: String {
        currentMonth.monthTitle
    }
    
    var daysInMonth: [Date?] {
        var days: [Date?] = []
        
        guard let range = calendar.range(of: .day, in: .month, for: currentMonth),
              let firstDay = calendar.date(from: calendar.dateComponents([.year, .month], from: currentMonth)) else {
            return []
        }
        
        // Get weekday of first day (1 = Sunday in US, adjust for Monday start)
        var weekday = calendar.component(.weekday, from: firstDay)
        weekday = weekday == 1 ? 7 : weekday - 1 // Convert to Monday = 1
        
        // Add empty days for padding
        for _ in 1..<weekday {
            days.append(nil)
        }
        
        // Add all days of the month
        for day in range {
            if let date = calendar.date(byAdding: .day, value: day - 1, to: firstDay) {
                days.append(date)
            }
        }
        
        return days
    }
    
    var body: some View {
        VStack(spacing: 16) {
            // Month Navigation
            HStack {
                Button(action: previousMonth) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(Color.accent)
                        .frame(width: 32, height: 32)
                        .background(Color.gbSurface2)
                        .clipShape(Circle())
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                }
                .accessibilityLabel("Mois précédent")

                Spacer()

                Text(monthTitle.capitalized)
                    .font(DS.Typography.title)
                    .foregroundStyle(Color.textPrimary)

                Spacer()

                Button(action: nextMonth) {
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(Color.accent)
                        .frame(width: 32, height: 32)
                        .background(Color.gbSurface2)
                        .clipShape(Circle())
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                }
                .accessibilityLabel("Mois suivant")
            }

            // Days of Week Header
            HStack {
                ForEach(daysOfWeek, id: \.self) { day in
                    Text(day)
                        .font(DS.Typography.label)
                        .foregroundStyle(Color.textTertiary)
                        .frame(maxWidth: .infinity)
                }
            }
            
            // Calendar Grid
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 8) {
                ForEach(Array(daysInMonth.enumerated()), id: \.offset) { _, date in
                    if let date = date {
                        CalendarDayCell(
                            date: date,
                            isSelected: calendar.isDate(date, inSameDayAs: selectedDate),
                            isToday: calendar.isDateInToday(date),
                            hasSession: datesWithSessions.contains(calendar.startOfDay(for: date))
                        ) {
                            selectedDate = date
                        }
                    } else {
                        Color.clear
                            .frame(height: 44)
                    }
                }
            }
        }
    }
    
    func previousMonth() {
        if let newMonth = calendar.date(byAdding: .month, value: -1, to: currentMonth) {
            currentMonth = newMonth
        }
    }
    
    func nextMonth() {
        if let newMonth = calendar.date(byAdding: .month, value: 1, to: currentMonth) {
            currentMonth = newMonth
        }
    }
}

// MARK: - Calendar Day Cell
struct CalendarDayCell: View {
    let date: Date
    let isSelected: Bool
    let isToday: Bool
    let hasSession: Bool
    let action: () -> Void
    
    private let calendar = Calendar.current
    
    var dayNumber: String {
        "\(calendar.component(.day, from: date))"
    }
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                ZStack {
                    // Selection/Today/session background
                    if isSelected {
                        RoundedRectangle(cornerRadius: DS.Radius.sm, style: .continuous)
                            .fill(Color.accent)
                            .frame(width: 34, height: 34)
                    } else if hasSession {
                        RoundedRectangle(cornerRadius: DS.Radius.sm, style: .continuous)
                            .fill(Color.gbSurface2)
                            .frame(width: 34, height: 34)
                    }
                    if isToday && !isSelected {
                        RoundedRectangle(cornerRadius: DS.Radius.sm, style: .continuous)
                            .stroke(Color.accent, lineWidth: 1.5)
                            .frame(width: 34, height: 34)
                    }

                    Text(dayNumber)
                        .font(DS.Typography.text(16, weight: isSelected || isToday ? .bold : .regular).monospacedDigit())
                        .foregroundStyle(isSelected ? Color.gbDark : (isToday ? Color.accent : Color.textPrimary))
                }

                // Dot indicator for sessions
                Circle()
                    .fill(hasSession ? Color.accent : Color.clear)
                    .frame(width: 5, height: 5)
            }
        }
        .frame(height: 50)
    }
}

// MARK: - Empty Diary View
struct EmptyDiaryView: View {
    var action: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            Spacer()

            EmptyState(
                icon: "book.closed",
                title: "Ton journal est vide",
                message: "Enregistre tes sessions de jeu pour garder une trace de tes aventures"
            )
            // Its natural height: a fixed one cut the message.
            .fixedSize(horizontal: false, vertical: true)

            PrimaryButton(title: "Ajouter une session", icon: "plus.circle.fill", action: action)
                .padding(.horizontal, 60)

            Spacer()
        }
    }
}

// MARK: - Add Play Session View
struct AddPlaySessionView: View {
    @Environment(GameStore.self) private var store
    @Environment(\.dismiss) var dismiss
    
    var preselectedGame: Game? = nil
    
    @State private var selectedGame: Game?
    @State private var date = Date()
    @State private var hours = 0
    @State private var minutes = 30
    @State private var notes = ""
    @State private var isSpoiler = false
    @State private var rating: Int = 0
    @State private var mood: MoodTag?
    @State private var status: GameStatus?
    @State private var showingGamePicker = false
    
    var canSave: Bool {
        selectedGame != nil && (hours > 0 || minutes > 0)
    }
    
    private static let statuses: [GameStatus] = [.playing, .completed, .wantToPlay]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: DS.Spacing.lg) {
                    gameHeader

                    if selectedGame != nil {
                        field("Statut") {
                            HStack(spacing: DS.Spacing.xxs) {
                                ForEach(Self.statuses, id: \.self) { option in
                                    Button { status = option } label: {
                                        Text(option.rawValue)
                                            .font(DS.Typography.captionMedium)
                                            .frame(maxWidth: .infinity)
                                            .padding(.vertical, DS.Spacing.xs)
                                            .background(status == option ? option.color : .clear, in: Capsule())
                                            .foregroundStyle(status == option ? Color.gbDark : Color.textSecondary)
                                    }
                                    .buttonStyle(.plain)
                                    .accessibilityAddTraits(status == option ? .isSelected : [])
                                }
                            }
                            .padding(DS.Spacing.xxs)
                            .background(Color.surfacePrimary, in: Capsule())
                        }
                    }

                    field("Note") {
                        StarRating(rating: $rating, editable: true, size: 28)
                    }

                    field("Durée") {
                        HStack {
                            Picker("Heures", selection: $hours) {
                                ForEach(Array(0..<24), id: \.self) { Text("\($0) h").tag($0) }
                            }
                            .pickerStyle(.wheel)
                            Picker("Minutes", selection: $minutes) {
                                ForEach(Array(stride(from: 0, to: 60, by: 5)), id: \.self) { Text("\($0) min").tag($0) }
                            }
                            .pickerStyle(.wheel)
                        }
                        .frame(height: 110)
                        .background(Color.surfacePrimary, in: RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous))
                    }

                    field("Date") {
                        DatePicker("Date et heure", selection: $date)
                            .labelsHidden()
                            .tint(.accent)
                    }

                    field("Ressenti") {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: DS.Spacing.xs) {
                                ForEach(MoodTag.allCases, id: \.self) { tag in
                                    Button { mood = mood == tag ? nil : tag } label: {
                                        Label(tag.rawValue, systemImage: tag.icon)
                                            .font(DS.Typography.captionMedium)
                                            .padding(.horizontal, DS.Spacing.sm)
                                            .padding(.vertical, DS.Spacing.xs)
                                            .background(mood == tag ? tag.color.opacity(0.18) : Color.surfacePrimary, in: Capsule())
                                            .foregroundStyle(mood == tag ? tag.color : Color.textSecondary)
                                    }
                                    .buttonStyle(.plain)
                                    .accessibilityAddTraits(mood == tag ? .isSelected : [])
                                }
                            }
                        }
                    }

                    field("Notes") {
                        VStack(alignment: .leading, spacing: DS.Spacing.sm) {
                            TextField("Qu'as-tu fait pendant cette session ?", text: $notes, axis: .vertical)
                                .lineLimit(3...6)
                                .padding(DS.Spacing.sm)
                                .background(Color.surfacePrimary, in: RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous))
                            Toggle(isOn: $isSpoiler) {
                                Label("Contient des spoilers", systemImage: "eye.slash")
                                    .font(DS.Typography.body)
                                    .foregroundStyle(Color.textSecondary)
                            }
                            .tint(DS.Colors.warning)
                        }
                    }
                }
                .padding()
            }
            .background(Color.gbDark.ignoresSafeArea())
            .safeAreaInset(edge: .bottom) {
                Button(action: saveSession) {
                    Text("Enregistrer dans le journal")
                        .font(DS.Typography.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(canSave ? Color.accent : Color.surfaceSecondary, in: RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous))
                        .foregroundStyle(canSave ? Color.white : Color.textTertiary)
                }
                .disabled(!canSave)
                .padding(.horizontal)
                .padding(.bottom, DS.Spacing.xs)
                .background(Color.gbDark)
            }
            .navigationTitle("Nouvelle entrée")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Annuler") { dismiss() }
                        .foregroundStyle(Color.accent)
                }
            }
            .sheet(isPresented: $showingGamePicker) {
                GamePickerView(selectedGame: $selectedGame)
            }
            .onAppear {
                if selectedGame == nil, let preselected = preselectedGame {
                    selectedGame = preselected
                }
            }
            .onChange(of: selectedGame?.id, initial: true) {
                status = selectedGame.map { Self.statuses.contains($0.status) ? $0.status : nil } ?? nil
            }
        }
    }

    /// Big cover, title and platform, like the launch video's entry sheet. Tap to change game.
    private var gameHeader: some View {
        Button { showingGamePicker = true } label: {
            HStack(spacing: DS.Spacing.md) {
                Group {
                    if let game = selectedGame {
                        CachedAsyncImage(url: game.artURL) { image in
                            image.resizable().aspectRatio(contentMode: .fill)
                        } placeholder: {
                            Rectangle().fill(game.coverColor.gradient)
                        }
                    } else {
                        RoundedRectangle(cornerRadius: DS.Radius.sm, style: .continuous)
                            .fill(Color.surfacePrimary)
                            .overlay(Image(systemName: "plus").font(.title2).foregroundStyle(Color.accent))
                    }
                }
                .frame(width: 72, height: 96)
                .clipShape(RoundedRectangle(cornerRadius: DS.Radius.sm, style: .continuous))
                .shadow(color: .black.opacity(0.4), radius: 6, y: 3)

                VStack(alignment: .leading, spacing: DS.Spacing.xxs) {
                    Text(selectedGame?.title ?? "Choisir un jeu")
                        .font(DS.Typography.title)
                        .foregroundStyle(Color.textPrimary)
                        .multilineTextAlignment(.leading)
                    if let game = selectedGame {
                        Text([game.platform, game.releaseYear].filter { !$0.isEmpty }.joined(separator: " · "))
                            .font(DS.Typography.caption)
                            .foregroundStyle(Color.textSecondary)
                        Text("Changer de jeu")
                            .font(DS.Typography.captionMedium)
                            .foregroundStyle(Color.accent)
                    }
                }
                Spacer(minLength: 0)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    private func field<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: DS.Spacing.xs) {
            Text(title.uppercased())
                .font(DS.Typography.overline)
                .tracking(1.2)
                .foregroundStyle(Color.textTertiary)
                .accessibilityAddTraits(.isHeader)
            content()
        }
    }

    private func saveSession() {
        guard let game = selectedGame else { return }
        
        let duration = hours * 60 + minutes
        let session = PlaySession(
            gameId: game.id,
            gameTitle: game.title,
            gameCoverURL: game.artURL?.absoluteString,
            gameCoverColor: game.coverColor,
            date: date,
            duration: duration,
            rating: rating > 0 ? rating : nil,
            notes: notes,
            isSpoiler: isSpoiler,
            mood: mood
        )
        
        store.addPlaySession(session)
        if let status, status != game.status {
            var updated = game
            updated.status = status
            store.updateGame(updated)
        }
        dismiss()
    }
}

// MARK: - Game Picker View
struct GamePickerView: View {
    @Environment(GameStore.self) private var store
    @Environment(\.dismiss) var dismiss
    @Binding var selectedGame: Game?
    @State private var searchText = ""
    
    var filteredGames: [Game] {
        if searchText.isEmpty {
            return store.myGames
        }
        return store.myGames.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
    }
    
    var body: some View {
        NavigationStack {
            List(filteredGames) { game in
                Button(action: {
                    selectedGame = game
                    dismiss()
                }) {
                    HStack {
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
                        .frame(width: 40, height: 50)
                        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.sm, style: .continuous))

                        VStack(alignment: .leading) {
                            Text(game.title)
                                .foregroundStyle(Color.textPrimary)
                            Text(game.platform)
                                .font(DS.Typography.caption)
                                .foregroundStyle(Color.textSecondary)
                        }

                        Spacer()

                        if selectedGame?.id == game.id {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(Color.accent)
                        }
                    }
                }
                .listRowBackground(Color.gbCard)
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .background(Color.gbDark)
            .searchable(text: $searchText, prompt: "Chercher dans ta collection")
            .navigationTitle("Choisir un jeu")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Fermer") { dismiss() }
                        .foregroundStyle(Color.textSecondary)
                }
            }
        }
    }
}

// MARK: - Preview
#Preview {
    DiaryView()
        .environment(GameStore())
}
