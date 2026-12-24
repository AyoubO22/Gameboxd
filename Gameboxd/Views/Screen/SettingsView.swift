//
//  SettingsView.swift
//  Gameboxd
//
//  Settings with themes, notifications, import/export
//

import SwiftUI
import UniformTypeIdentifiers
import UserNotifications

struct SettingsView: View {
    @Environment(GameStore.self) private var store
    @State private var showingExportSheet = false
    @State private var showingImportPicker = false
    @State private var showingDeleteConfirmation = false
    @State private var showingDeleteAccount = false
    @State private var accountError: String?
    private let account = AccountService.shared
    @State private var exportedFileURL: URL?
    @State private var showingImportError = false
    @State private var importErrorMessage = ""
    @State private var showingExportError = false
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = true
    
    var body: some View {
        List {
            // Appearance Section
            Section {
                NavigationLink(destination: AppIconPickerView()) {
                    SettingsRow(icon: "app.fill", title: String(localized: "Icône de l'app"), color: .blue)
                }
            } header: {
                Text("Apparence")
            }
            .listRowBackground(Color.gbCard)
            
            // Notifications Section
            Section {
                NavigationLink(destination: NotificationsSettingsView()) {
                    SettingsRow(icon: "bell.fill", title: String(localized: "Notifications"), color: .red)
                }
            } header: {
                Text("Notifications")
            }
            .listRowBackground(Color.gbCard)
            
            // Data Section
            Section {
                // iCloudSyncView is hidden: iCloud Key-Value Storage needs a paid Apple
                // Developer account. Add the capability, then restore this link:
                // NavigationLink(destination: iCloudSyncView()) {
                //     SettingsRow(icon: "icloud.fill", title: "Synchronisation iCloud", color: .blue)
                // }

                Button(action: exportData) {
                    SettingsRow(icon: "square.and.arrow.up.fill", title: String(localized: "Exporter mes données"), color: .green)
                }
                
                Button(action: { showingImportPicker = true }) {
                    SettingsRow(icon: "square.and.arrow.down.fill", title: String(localized: "Importer des données"), color: .orange)
                }
                
                NavigationLink(destination: CustomTagsView()) {
                    SettingsRow(icon: "tag.fill", title: String(localized: "Mes tags personnalisés"), color: .cyan)
                }
            } header: {
                Text("Données")
            }
            .listRowBackground(Color.gbCard)
            
            // Account Section
            Section {
                NavigationLink(destination: EditProfileView()) {
                    SettingsRow(icon: "person.fill", title: String(localized: "Profil"), color: .blue)
                }
                
                NavigationLink(destination: LinkedAccountsView()) {
                    SettingsRow(icon: "link", title: String(localized: "Comptes liés (PSN, Steam)"), color: .cyan)
                }
                
                Button(action: { showingDeleteConfirmation = true }) {
                    SettingsRow(icon: "trash.fill", title: String(localized: "Supprimer toutes les données"), color: .red)
                }
                
                Button(action: { store.logout() }) {
                    SettingsRow(icon: "rectangle.portrait.and.arrow.right", title: String(localized: "Déconnexion"), color: .gray)
                }

                if account.isSignedIn {
                    Toggle(isOn: Bindable(SocialService.shared).isSharing) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Profil public")
                            Text("Ta collection, tes notes, tes critiques et ton activité sont visibles par les autres joueurs.")
                                .font(DS.Typography.caption)
                                .foregroundStyle(Color.textSecondary)
                        }
                    }
                    .tint(.accent)

                    Toggle(isOn: Bindable(OnlineBackup.shared).isOn) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Sauvegarde en ligne")
                            Text("Tes jeux, ton journal, tes listes et tes notes privées te suivent si tu changes de téléphone. Les autres joueurs ne peuvent pas la voir. La désactiver efface la copie en ligne.")
                                .font(DS.Typography.caption)
                                .foregroundStyle(Color.textSecondary)
                        }
                    }
                    .tint(.accent)

                    NavigationLink(destination: BlockedPlayersView()) {
                        SettingsRow(icon: "hand.raised.fill", title: String(localized: "Joueurs bloqués"), color: .orange)
                    }

                    Button(action: { showingDeleteAccount = true }) {
                        SettingsRow(icon: "person.crop.circle.badge.xmark", title: String(localized: "Supprimer mon compte"), color: .red)
                    }
                }
            } header: {
                Text("Compte")
            }
            .listRowBackground(Color.gbCard)
            
            // About Section
            Section {
                NavigationLink(destination: AboutView()) {
                    SettingsRow(icon: "info.circle.fill", title: String(localized: "À propos"), color: .gray)
                }

                NavigationLink(destination: LegalView(page: .terms)) {
                    SettingsRow(icon: "doc.text.fill", title: String(localized: "Conditions d'utilisation"), color: .gray)
                }

                NavigationLink(destination: LegalView(page: .privacy)) {
                    SettingsRow(icon: "lock.fill", title: String(localized: "Politique de confidentialité"), color: .gray)
                }

                if let email = AppInfo.contactEmail, let url = URL(string: "mailto:\(email)") {
                    Link(destination: url) {
                        SettingsRow(icon: "envelope.fill", title: String(localized: "Nous contacter"), color: .blue)
                    }
                }

                Button { hasCompletedOnboarding = false } label: {
                    SettingsRow(icon: "sparkles", title: String(localized: "Revoir la présentation"), color: .gbCoral)
                }
                
                if let url = URL(string: "https://rawg.io") {
                    Link(destination: url) {
                        SettingsRow(icon: "globe", title: String(localized: "Données fournies par RAWG"), color: .gbCoral)
                    }
                }
            } header: {
                Text("Informations")
            }
            .listRowBackground(Color.gbCard)
            
            // App Version
            Section {
                HStack {
                    Spacer()
                    VStack(spacing: 4) {
                        Text(AppInfo.name)
                            .font(DS.Typography.headline)
                            .foregroundColor(.textSecondary)
                        Text("Version 1.0.0")
                            .font(DS.Typography.caption)
                            .foregroundColor(.textSecondary.opacity(0.7))
                    }
                    Spacer()
                }
                .listRowBackground(Color.clear)
            }
        }
        .scrollContentBackground(.hidden)
        .background(Color.gbDark.ignoresSafeArea())
        .navigationTitle("Paramètres")
        .sheet(isPresented: $showingExportSheet) {
            if let url = exportedFileURL {
                ShareSheet(items: [url])
                    .presentationDetents([.medium, .large])
            }
        }
        .fileImporter(
            isPresented: $showingImportPicker,
            allowedContentTypes: [.json],
            allowsMultipleSelection: false
        ) { result in
            handleImport(result)
        }
        .alert("Supprimer ton compte ?", isPresented: $showingDeleteAccount) {
            Button("Annuler", role: .cancel) {}
            Button("Supprimer", role: .destructive) {
                Task {
                    do {
                        let id = account.profile?.id
                        try await account.deleteAccount()
                        store.logout()
                        if let id { store.deleteLocalData(forAccount: id) }
                    } catch {
                        accountError = error.localizedDescription
                    }
                }
            }
        } message: {
            Text("Ton profil public, tes abonnements, ton activité et ta sauvegarde en ligne seront effacés. Les jeux enregistrés sur ce téléphone restent.")
        }
        .alert("Oups", isPresented: Binding(get: { accountError != nil }, set: { if !$0 { accountError = nil } })) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(accountError ?? "")
        }
        .alert("Supprimer toutes les données ?", isPresented: $showingDeleteConfirmation) {
            Button("Annuler", role: .cancel) {}
            Button("Supprimer", role: .destructive) {
                store.deleteAllData()
            }
        } message: {
            Text("Cette action est irréversible. Toutes tes données seront perdues.")
        }
        .alert("Échec de l'import", isPresented: $showingImportError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(importErrorMessage)
        }
        .alert("Échec de l'export", isPresented: $showingExportError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Impossible d'exporter les données. Réessaie plus tard.")
        }
    }
    
    func exportData() {
        if let url = store.exportData() {
            exportedFileURL = url
            // Small delay to ensure the URL is set before presenting the sheet
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                showingExportSheet = true
            }
        } else {
            showingExportError = true
        }
    }
    
    func handleImport(_ result: Result<[URL], Error>) {
        switch result {
        case .success(let urls):
            if let url = urls.first {
                let success = store.importData(from: url)
                if !success {
                    importErrorMessage = String(localized: "Le fichier sélectionné n'a pas pu être lu. Vérifie qu'il s'agit d'un export \(AppInfo.name) valide.")
                    showingImportError = true
                }
            }
        case .failure(let error):
            importErrorMessage = String(localized: "Impossible d'accéder au fichier : \(error.localizedDescription)")
            showingImportError = true
        }
    }
}

// MARK: - Settings Row
struct SettingsRow: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(DS.Typography.bodyLarge)
                .foregroundColor(.textPrimary)
                .frame(width: 28, height: 28)
                .background(color)
                .cornerRadius(6)
            
            Text(title)
                .foregroundColor(.textPrimary)
            
            Spacer()
        }
    }
}

// MARK: - App Icon Picker
struct AppIconPickerView: View {
    let iconNames = ["AppIcon", "AppIcon-Dark", "AppIcon-Retro", "AppIcon-Minimal"]
    @State private var selectedIcon: String? = nil
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                ForEach(iconNames, id: \.self) { iconName in
                    Button(action: { setAppIcon(iconName) }) {
                        VStack(spacing: 8) {
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.gbCard)
                                .frame(width: 80, height: 80)
                                .overlay(
                                    Image(systemName: "gamecontroller.fill")
                                        .font(DS.Typography.largeTitle)
                                        .foregroundColor(.gbCoral)
                                )
                            
                            Text(iconName.replacingOccurrences(of: "AppIcon-", with: ""))
                                .font(DS.Typography.caption)
                                .foregroundColor(.textPrimary)
                        }
                    }
                }
            }
            .padding()
        }
        .background(Color.gbDark.ignoresSafeArea())
        .navigationTitle("Icône de l'app")
    }
    
    func setAppIcon(_ name: String) {
        let iconName = name == "AppIcon" ? nil : name
        UIApplication.shared.setAlternateIconName(iconName)
    }
}

// MARK: - Notifications Settings
struct NotificationsSettingsView: View {
    @Environment(GameStore.self) private var store
    @AppStorage("gameboxd_backlog_reminders") private var backlogReminders = true
    @AppStorage("gameboxd_backlog_reminder_days") private var backlogReminderDays = 7
    @State private var notificationStatus: UNAuthorizationStatus = .notDetermined
    @State private var showingPermissionAlert = false
    @State private var permissionAlertMessage = ""
    
    var body: some View {
        List {
            Section {
                Toggle("Rappels backlog", isOn: $backlogReminders)
                    .toggleStyle(SwitchToggleStyle(tint: .gbCoral))
                
                if backlogReminders {
                    Stepper("Rappeler après \(backlogReminderDays) jours", value: $backlogReminderDays, in: 3...30)
                }
            } header: {
                Text("Backlog")
            } footer: {
                Text("Rappelle-toi de jouer aux jeux qui attendent dans ton backlog")
            }
            .listRowBackground(Color.gbCard)
            
            Section {
                Toggle("Succès débloqués", isOn: Bindable(store).achievementAlerts)
                    .toggleStyle(SwitchToggleStyle(tint: .gbCoral))
            } header: {
                Text("Succès")
            }
            .listRowBackground(Color.gbCard)
            
            Section {
                HStack {
                    Text("Statut")
                        .foregroundColor(.textPrimary)
                    Spacer()
                    Text(notificationStatusText)
                        .foregroundColor(notificationStatusColor)
                        .fontWeight(.medium)
                }
                
                if notificationStatus == .denied {
                    Button("Ouvrir les réglages") {
                        if let url = URL(string: UIApplication.openSettingsURLString) {
                            UIApplication.shared.open(url)
                        }
                    }
                    .foregroundColor(.gbCoral)
                } else if notificationStatus == .notDetermined {
                    Button("Demander l'autorisation") {
                        requestNotificationPermission()
                    }
                    .foregroundColor(.gbCoral)
                }
                
                if notificationStatus == .authorized {
                    Button("Tester les notifications") {
                        sendTestNotification()
                    }
                    .foregroundColor(.orange)
                }
            } header: {
                Text("Permissions")
            }
            .listRowBackground(Color.gbCard)
        }
        .scrollContentBackground(.hidden)
        .background(Color.gbDark.ignoresSafeArea())
        .navigationTitle("Notifications")
        .foregroundColor(.textPrimary)
        .onChange(of: backlogReminders) { _, _ in updateBacklogReminder() }
        .onChange(of: backlogReminderDays) { _, _ in updateBacklogReminder() }
        .onAppear {
            checkNotificationStatus()
            updateBacklogReminder()
        }
        .alert("Notifications", isPresented: $showingPermissionAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(permissionAlertMessage)
        }
    }
    
    var notificationStatusText: String {
        switch notificationStatus {
        case .authorized: return String(localized: "Autorisées ✓")
        case .denied: return String(localized: "Refusées")
        case .notDetermined: return String(localized: "Non configuré")
        case .provisional: return String(localized: "Provisoire")
        case .ephemeral: return String(localized: "Éphémère")
        @unknown default: return String(localized: "Inconnu")
        }
    }
    
    var notificationStatusColor: Color {
        switch notificationStatus {
        case .authorized, .provisional, .ephemeral: return .green
        case .denied: return .red
        case .notDetermined: return .orange
        @unknown default: return .gray
        }
    }
    
    func checkNotificationStatus() {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            DispatchQueue.main.async {
                notificationStatus = settings.authorizationStatus
            }
        }
    }
    
    func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            DispatchQueue.main.async {
                checkNotificationStatus()
                if granted {
                    permissionAlertMessage = String(localized: "Notifications activées avec succès !")
                } else if let error = error {
                    permissionAlertMessage = String(localized: "Erreur : \(error.localizedDescription)")
                } else {
                    permissionAlertMessage = String(localized: "Les notifications ont été refusées. Tu peux les activer dans Réglages > \(AppInfo.name).")
                }
                showingPermissionAlert = true
            }
        }
    }
    
    func sendTestNotification() {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            guard settings.authorizationStatus == .authorized else {
                DispatchQueue.main.async {
                    permissionAlertMessage = String(localized: "Les notifications ne sont pas autorisées. Active-les d'abord.")
                    showingPermissionAlert = true
                }
                return
            }
            
            let content = UNMutableNotificationContent()
            content.title = AppInfo.name
            content.body = String(localized: "Les notifications fonctionnent ! Tu seras rappelé de jouer.")
            content.sound = .default
            
            let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
            let request = UNNotificationRequest(identifier: "test_notification_\(Date().timeIntervalSince1970)", content: content, trigger: trigger)
            
            UNUserNotificationCenter.current().add(request) { error in
                DispatchQueue.main.async {
                    if let error = error {
                        permissionAlertMessage = String(localized: "Erreur : \(error.localizedDescription)")
                    } else {
                        permissionAlertMessage = String(localized: "Notification envoyée ! Elle apparaîtra dans 1 seconde.")
                    }
                    showingPermissionAlert = true
                }
            }
        }
    }
    
    /// Keeps the single pending backlog reminder in line with the saved settings.
    func updateBacklogReminder() {
        cancelBacklogReminders()
        guard backlogReminders, let randomGame = store.randomBacklogPick() else { return }
        
        let content = UNMutableNotificationContent()
        content.title = String(localized: "Un jeu t'attend !")
        content.body = String(localized: "Que dirais-tu de lancer \(randomGame.title) ?")
        content.sound = .default
        
        // Every N days, matching "Rappeler après N jours".
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: TimeInterval(backlogReminderDays * 86_400), repeats: true)
        let request = UNNotificationRequest(identifier: "backlog_reminder", content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request)
    }
    
    func cancelBacklogReminders() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["backlog_reminder"])
    }
}

// MARK: - Custom Tags View
struct CustomTagsView: View {
    @Environment(GameStore.self) private var store
    @State private var showingAddTag = false
    @State private var newTagName = ""
    @State private var newTagColor = Color.blue
    @State private var newTagIcon = "tag.fill"
    
    let iconOptions = ["tag.fill", "star.fill", "heart.fill", "flame.fill", "bolt.fill", "leaf.fill", "crown.fill", "flag.fill"]
    
    var body: some View {
        List {
            // Existing Tags
            Section {
                ForEach(store.customTags) { tag in
                    HStack {
                        Image(systemName: tag.icon)
                            .foregroundColor(tag.color)
                            .frame(width: 30)
                        
                        Text(tag.name)
                            .foregroundColor(.textPrimary)
                        
                        Spacer()
                    }
                }
                .onDelete(perform: deleteTag)
            } header: {
                Text("Mes tags")
            }
            .listRowBackground(Color.gbCard)
            
            // Add New Tag
            Section {
                TextField("Nom du tag", text: $newTagName)
                    .foregroundColor(.textPrimary)
                
                ColorPicker("Couleur", selection: $newTagColor)
                
                Picker("Icône", selection: $newTagIcon) {
                    ForEach(iconOptions, id: \.self) { icon in
                        Image(systemName: icon).tag(icon)
                    }
                }
                
                Button("Ajouter le tag") {
                    addTag()
                }
                .foregroundColor(.gbCoral)
                .disabled(newTagName.isEmpty)
            } header: {
                Text("Nouveau tag")
            }
            .listRowBackground(Color.gbCard)
            
            // Suggestions
            Section {
                ForEach(CustomTag.suggestions) { tag in
                    Button(action: { addSuggestedTag(tag) }) {
                        HStack {
                            Image(systemName: tag.icon)
                                .foregroundColor(tag.color)
                                .frame(width: 30)
                            
                            Text(tag.name)
                                .foregroundColor(.textPrimary)
                            
                            Spacer()
                            
                            if store.customTags.contains(where: { $0.name == tag.name }) {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.gbCoral)
                            } else {
                                Image(systemName: "plus")
                                    .foregroundColor(.textSecondary)
                            }
                        }
                    }
                }
            } header: {
                Text("Suggestions")
            }
            .listRowBackground(Color.gbCard)
        }
        .scrollContentBackground(.hidden)
        .background(Color.gbDark.ignoresSafeArea())
        .navigationTitle("Tags personnalisés")
    }
    
    func addTag() {
        let tag = CustomTag(name: newTagName, colorHex: newTagColor.toHex(), icon: newTagIcon)
        store.addCustomTag(tag)
        newTagName = ""
    }
    
    func addSuggestedTag(_ tag: CustomTag) {
        if !store.customTags.contains(where: { $0.name == tag.name }) {
            store.addCustomTag(tag)
        }
    }
    
    func deleteTag(at offsets: IndexSet) {
        store.customTags.remove(atOffsets: offsets)
        store.saveCustomTags()
    }
}

// MARK: - About View
struct AboutView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // App Icon
                ZStack {
                    Circle()
                        .fill(Color.gbCoral.gradient)
                        .frame(width: 100, height: 100)
                    
                    Image(systemName: "gamecontroller.fill")
                        .font(.system(size: 45))
                        .foregroundColor(.gbDark)
                }
                
                Text(AppInfo.name)
                    .font(DS.Typography.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.textPrimary)
                
                Text("Version 1.0.0")
                    .font(DS.Typography.body)
                    .foregroundColor(.textSecondary)
                
                Text("Ton journal de jeux vidéo personnel. Track tes jeux, note tes expériences, et découvre de nouveaux titres.")
                    .font(DS.Typography.bodyLarge)
                    .foregroundColor(.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                
                // Credits
                VStack(spacing: 16) {
                    Text("Crédits")
                        .font(DS.Typography.headline)
                        .foregroundColor(.textPrimary)
                    
                    VStack(spacing: 8) {
                        Text("Données de jeux par RAWG.io")
                        Text("Développé en SwiftUI")
                    }
                    .font(DS.Typography.caption)
                    .foregroundColor(.textSecondary)
                }
                .padding(.top)
                
                Spacer()
            }
            .padding(.vertical, 40)
        }
        .background(Color.gbDark.ignoresSafeArea())
        .navigationTitle("À propos")
    }
}

// MARK: - Share Sheet
struct ShareSheet: UIViewControllerRepresentable {
    let items: [Any]
    
    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }
    
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

// MARK: - iCloud Sync View
struct iCloudSyncView: View {
    @Environment(GameStore.self) private var store
    @State private var iCloudEnabled = false
    @State private var autoSync = true
    @State private var lastSyncDate: Date?
    @State private var syncStatus: SyncStatus = .idle
    @State private var showingSyncAlert = false
    @State private var alertMessage = ""
    
    enum SyncStatus {
        case idle, syncing, success, error
        
        var color: Color {
            switch self {
            case .idle: return .gray
            case .syncing: return .blue
            case .success: return .green
            case .error: return .red
            }
        }
        
        var icon: String {
            switch self {
            case .idle: return "icloud"
            case .syncing: return "arrow.triangle.2.circlepath.icloud"
            case .success: return "checkmark.icloud"
            case .error: return "exclamationmark.icloud"
            }
        }
    }
    
    var body: some View {
        List {
            // Status Section
            Section {
                HStack {
                    ZStack {
                        Circle()
                            .fill(syncStatus.color.opacity(0.2))
                            .frame(width: 50, height: 50)
                        
                        Image(systemName: syncStatus.icon)
                            .font(DS.Typography.title)
                            .foregroundColor(syncStatus.color)
                            .symbolEffect(.pulse, isActive: syncStatus == .syncing)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(iCloudEnabled ? "iCloud activé" : "iCloud désactivé")
                            .font(DS.Typography.headline)
                            .foregroundColor(.textPrimary)
                        
                        if let lastSync = lastSyncDate {
                            Text("Dernière sync: \(lastSync.formatted(Date.FormatStyle(date: .abbreviated, time: .shortened, locale: .app)))")
                                .font(DS.Typography.caption)
                                .foregroundColor(.textSecondary)
                        } else {
                            Text("Jamais synchronisé")
                                .font(DS.Typography.caption)
                                .foregroundColor(.textSecondary)
                        }
                    }
                    
                    Spacer()
                }
                .padding(.vertical, 8)
            }
            .listRowBackground(Color.gbCard)
            
            // Settings Section
            Section {
                Toggle("Activer iCloud", isOn: $iCloudEnabled)
                    .toggleStyle(SwitchToggleStyle(tint: .gbCoral))
                
                if iCloudEnabled {
                    Toggle("Synchronisation automatique", isOn: $autoSync)
                        .toggleStyle(SwitchToggleStyle(tint: .gbCoral))
                }
            } header: {
                Text("Paramètres")
            }
            .listRowBackground(Color.gbCard)
            
            // Actions Section
            if iCloudEnabled {
                Section {
                    Button(action: syncNow) {
                        HStack {
                            Image(systemName: "arrow.triangle.2.circlepath")
                            Text("Synchroniser maintenant")
                        }
                    }
                    .foregroundColor(.gbCoral)
                    
                    Button(action: uploadToiCloud) {
                        HStack {
                            Image(systemName: "icloud.and.arrow.up")
                            Text("Envoyer vers iCloud")
                        }
                    }
                    .foregroundColor(.blue)
                    
                    Button(action: downloadFromiCloud) {
                        HStack {
                            Image(systemName: "icloud.and.arrow.down")
                            Text("Récupérer depuis iCloud")
                        }
                    }
                    .foregroundColor(.orange)
                } header: {
                    Text("Actions")
                }
                .listRowBackground(Color.gbCard)
            }
            
            // Info Section
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "info.circle.fill")
                            .foregroundColor(.blue)
                        Text("Comment ça marche ?")
                            .fontWeight(.medium)
                    }
                    
                    Text("La synchronisation iCloud permet de garder tes jeux, sessions et statistiques synchronisés sur tous tes appareils Apple connectés au même compte iCloud.")
                        .font(DS.Typography.caption)
                        .foregroundColor(.textSecondary)
                }
                .padding(.vertical, 8)
            } header: {
                Text("À propos")
            }
            .listRowBackground(Color.gbCard)
            
            // Data Info
            Section {
                DataInfoRow(title: String(localized: "Jeux"), count: store.myGames.count)
                DataInfoRow(title: String(localized: "Sessions"), count: store.playSessions.count)
                DataInfoRow(title: String(localized: "Listes"), count: store.gameLists.count)
                DataInfoRow(title: String(localized: "Objectifs"), count: store.monthlyGoals.count)
            } header: {
                Text("Données à synchroniser")
            }
            .listRowBackground(Color.gbCard)
        }
        .scrollContentBackground(.hidden)
        .background(Color.gbDark.ignoresSafeArea())
        .navigationTitle("iCloud Sync")
        .foregroundColor(.textPrimary)
        .onAppear {
            loadSyncSettings()
        }
        .onChange(of: iCloudEnabled) { _, newValue in
            saveSyncSettings()
            store.setICloudObservation(newValue)
        }
        .alert("Synchronisation", isPresented: $showingSyncAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(alertMessage)
        }
    }
    
    func loadSyncSettings() {
        iCloudEnabled = UserDefaults.standard.bool(forKey: "icloud_enabled")
        autoSync = UserDefaults.standard.object(forKey: "icloud_auto_sync") as? Bool ?? true
        if let date = UserDefaults.standard.object(forKey: "icloud_last_sync") as? Date {
            lastSyncDate = date
        }
    }
    
    func saveSyncSettings() {
        UserDefaults.standard.set(iCloudEnabled, forKey: "icloud_enabled")
        UserDefaults.standard.set(autoSync, forKey: "icloud_auto_sync")
    }
    
    func syncNow() {
        uploadToiCloud()
        lastSyncDate = Date()
        UserDefaults.standard.set(lastSyncDate, forKey: "icloud_last_sync")
        syncStatus = .success
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            syncStatus = .idle
        }
    }
    
    func uploadToiCloud() {
        store.uploadToICloud()
        alertMessage = String(localized: "Données envoyées vers iCloud avec succès !")
        showingSyncAlert = true
    }
    
    func downloadFromiCloud() {
        let importedCount = store.mergeFromICloud()
        alertMessage = importedCount > 0 ?
            String(localized: "\(importedCount) nouveaux éléments importés depuis iCloud !") :
            String(localized: "Tes données sont déjà à jour !")
        showingSyncAlert = true
    }
}

// MARK: - Data Info Row
struct DataInfoRow: View {
    let title: String
    let count: Int
    
    var body: some View {
        HStack {
            Text(title)
                .foregroundColor(.textPrimary)
            Spacer()
            Text("\(count)")
                .foregroundColor(.textSecondary)
        }
    }
}

// MARK: - Preview
#Preview {
    NavigationStack {
        SettingsView()
            .environment(GameStore())
    }
}
