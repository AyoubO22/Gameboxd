//
//  ContentView.swift
//  Gameboxd
//
//  Root view that switches between Auth and Main app
//

import SwiftUI

struct ContentView: View {
    @Environment(GameStore.self) private var store
    @Environment(TimerManager.self) private var timerManager
    @State private var showingAchievementToast = false
    @State private var toastAchievement: Achievement?
    @State private var achievementQueue: [Achievement] = []
    @State private var showingUsernameSetup = false
    /// The app sits under the onboarding until it's done: nothing pops up over it before then.
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @Environment(\.scenePhase) private var scenePhase
    #if DEBUG
    @State private var debugGame: Game?
    @State private var showingDebugScreen = false
    #endif

    var body: some View {
        ZStack {
            Group {
                if store.isLoggedIn {
                    MainTabView(onStopSession: logTimedSession)
                } else {
                    AuthView()
                }
            }
            .animation(.easeInOut, value: store.isLoggedIn)

            // Achievement Toast Overlay
            VStack {
                if showingAchievementToast, let achievement = toastAchievement {
                    AchievementToast(achievement: achievement)
                        .transition(.asymmetric(
                            insertion: .move(edge: .top).combined(with: .opacity),
                            removal: .move(edge: .top).combined(with: .opacity)
                        ))
                        .zIndex(100)
                }
                Spacer()
            }
        }
        .onChange(of: store.recentlyUnlockedAchievements) { _, newAchievements in
            if !newAchievements.isEmpty {
                achievementQueue.append(contentsOf: newAchievements)
                store.recentlyUnlockedAchievements.removeAll()
                if !showingAchievementToast {
                    showNextAchievement()
                }
            }
        }
        .onChange(of: store.isLoggedIn) { _, _ in
            checkUsernameSetup()
        }
        .onChange(of: hasCompletedOnboarding) { _, _ in
            checkUsernameSetup()
        }
        // Also on launch: if the app was killed mid-setup, isLoggedIn is already
        // true and onChange never fires.
        .onAppear(perform: checkUsernameSetup)
        .task {
            #if DEBUG
            // The demo shelf stays offline: without the account restore nothing syncs or is
            // shared, and switchAccount can't load the real collection over it.
            if DemoShelf.isOn { return }
            #endif
            LibrarySync.shared.store = store
            await AccountService.shared.restore()
            // Offline, the profile can't load: stay on the space the app opened with.
            if let id = AccountService.shared.profile?.id {
                store.switchAccount(to: id)
                // The backup first: it has everything, the public mirror only the games.
                if await OnlineBackup.shared.sync(store) { await LibrarySync.shared.restore(into: store) }
            }
            await SocialService.shared.migrateLegacySharing()
            await SocialService.shared.loadFollowing()
            await LibrarySync.shared.pushCurrent()
            await SteamSync.shared.run(store: store)
        }
        .onChange(of: scenePhase) { _, phase in
            // Back from a game: pick up the play Steam just recorded.
            if phase == .active { Task { await SteamSync.shared.run(store: store) } }
        }
        .sheet(isPresented: $showingUsernameSetup) {
            UsernameSetupView()
                .environment(store)
        }
        #if DEBUG
        // Launch argument `-debugOpenGame "<title>"`: open that game's page, for simulator screenshots.
        // The demo shelf's covers arrive a while after launch: wait for this one's (up to 90 s), so
        // the page, which keeps its own copy of the game, opens with its art.
        .task {
            guard let title = UserDefaults.standard.string(forKey: "debugOpenGame") else { return }
            for _ in 0..<90 {
                if let game = store.myGames.first(where: { $0.title == title }), !DemoShelf.isOn || game.boxArtURL?.isEmpty == false {
                    debugGame = game
                    return
                }
                try? await Task.sleep(for: .seconds(1))
            }
            debugGame = store.myGames.first { $0.title == title }
        }
        .fullScreenCover(item: $debugGame) { game in
            NavigationStack { GameDetailView(game: game) }
        }
        // Launch argument `-debugScreen stats`: open a page that sits behind the tabs.
        .task { showingDebugScreen = UserDefaults.standard.string(forKey: "debugScreen") != nil }
        .fullScreenCover(isPresented: $showingDebugScreen) {
            NavigationStack {
                switch UserDefaults.standard.string(forKey: "debugScreen") {
                case "stats": StatisticsView()
                case "goals": GoalsView()
                case "achievements": AchievementsView()
                case "accounts": LinkedAccountsView()
                case "social": SocialView()
                case "recommendations": RecommendationsView()
                case "auth": AuthView()
                case "poster": ShelfPosterView()
                case "feed": DemoFeedView()
                case "signup": AuthView(signingUp: true)
                case "terms": LegalView(page: .terms)
                case "privacy": LegalView(page: .privacy)
                case "comments": CommentsView(activity: DemoShelf.feed[0], demo: DemoShelf.comments)
                default: SettingsView()
                }
            }
        }
        #endif
    }

    /// Stops the live timer and records it as a diary session.
    func logTimedSession() {
        guard let game = timerManager.activeGame else { return }
        let minutes = timerManager.stop()
        store.addPlaySession(PlaySession(
            gameId: game.id,
            gameTitle: game.title,
            gameCoverURL: game.artURL?.absoluteString,
            gameCoverColor: game.coverColor,
            duration: minutes
        ))
        HapticManager.notification(.success)
    }

    func checkUsernameSetup() {
        if hasCompletedOnboarding && store.isLoggedIn && store.userProfile.needsUsernameSetup {
            showingUsernameSetup = true
        }
    }

    func showNextAchievement() {
        guard !achievementQueue.isEmpty else { return }
        let achievement = achievementQueue.removeFirst()
        toastAchievement = achievement
        HapticManager.notification(.success)
        withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
            showingAchievementToast = true
        }

        Task {
            try? await Task.sleep(for: .seconds(3))
            withAnimation(.spring()) {
                showingAchievementToast = false
            }
            try? await Task.sleep(for: .milliseconds(500))
            showNextAchievement()
        }
    }
}

// MARK: - Achievement Toast

struct AchievementToast: View {
    let achievement: Achievement

    var body: some View {
        HStack(spacing: DS.Spacing.md) {
            // Icon container — accent tint, no gradient, no colored shadow
            ZStack {
                RoundedRectangle(cornerRadius: DS.Radius.sm, style: .continuous)
                    .fill(Color.accent.opacity(0.15))
                    .frame(width: 44, height: 44)

                Image(systemName: achievement.category.icon)
                    .font(DS.Typography.title)
                    .foregroundStyle(Color.accent)
            }

            VStack(alignment: .leading, spacing: DS.Spacing.xxs) {
                HStack(spacing: DS.Spacing.xxs) {
                    Image(systemName: "trophy.fill")
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(Color.accent)

                    Text("Succès débloqué")
                        .font(DS.Typography.captionMedium)
                        .foregroundStyle(Color.accent)
                }

                Text(achievement.title)
                    .font(DS.Typography.headline)
                    .foregroundStyle(Color.textPrimary)

                Text(achievement.description)
                    .font(DS.Typography.micro)
                    .foregroundStyle(Color.textTertiary)
                    .lineLimit(1)
            }

            Spacer(minLength: 0)
        }
        .padding(.horizontal, DS.Spacing.md)
        .padding(.vertical, DS.Spacing.sm)
        .background(
            RoundedRectangle(cornerRadius: DS.Radius.lg, style: .continuous)
                .fill(Color.surfacePrimary)
                .shadow(color: .black.opacity(0.25), radius: 16, x: 0, y: 8)
        )
        .overlay(
            RoundedRectangle(cornerRadius: DS.Radius.lg, style: .continuous)
                .stroke(Color.separator, lineWidth: 1)
        )
        .padding(.horizontal, DS.Spacing.md)
        .padding(.top, DS.Spacing.xs)
    }
}

#Preview {
    ContentView()
        .environment(GameStore())
}
