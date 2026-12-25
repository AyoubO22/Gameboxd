//
//  LegalView.swift
//  Gameboxd
//
//  Terms of use and privacy policy, readable offline and before signing up. They describe
//  what the app and server/ really do: change them together.
//

import SwiftUI

enum LegalPage: String, Identifiable {
    case terms, privacy

    struct Section {
        let title: String
        let text: String
    }

    var id: String { rawValue }

    /// When the texts last changed.
    static let updated = DateComponents(calendar: Calendar(identifier: .gregorian), year: 2026, month: 12, day: 25).date ?? .now

    var title: String {
        switch self {
        case .terms: String(localized: "Conditions d'utilisation")
        case .privacy: String(localized: "Politique de confidentialité")
        }
    }

    var sections: [Section] {
        switch self {
        case .terms: [
            Section(title: String(localized: "Ton compte"),
                    text: String(localized: "Tu dois avoir au moins 13 ans, ou l'âge requis dans ton pays pour créer un compte seul (15 ans en France, par exemple). Garde ton mot de passe pour toi. Un compte sert à une seule personne, et ton pseudo ne doit pas te faire passer pour quelqu'un d'autre.")),
            Section(title: String(localized: "Ce que tu publies"),
                    text: String(localized: "Tes notes, critiques et commentaires restent à toi. En les publiant, tu nous permets de les afficher aux autres joueurs dans l'app. Tu en es responsable, et tu peux les supprimer quand tu veux.")),
            Section(title: String(localized: "Ce qui est interdit"),
                    text: String(localized: "Aucune tolérance pour le harcèlement, les menaces, la haine, les contenus sexuels ou violents choquants, le spam, les arnaques et la publication d'informations privées sur quelqu'un.")),
            Section(title: String(localized: "Signaler et bloquer"),
                    text: String(localized: "Tu peux signaler une activité, un commentaire ou un joueur, et bloquer quelqu'un, avec le menu « … ». Nous examinons les signalements sous 24 heures. Nous retirons ce qui enfreint ces règles et supprimons le compte des personnes responsables.")),
            Section(title: String(localized: "Les jeux et leurs images"),
                    text: String(localized: "Les noms, jaquettes et images des jeux appartiennent à leurs éditeurs. \(AppInfo.name) n'est lié ni à eux, ni à Sony, ni à Valve, ni à Nintendo, ni à Microsoft.")),
            Section(title: String(localized: "Le service"),
                    text: String(localized: "\(AppInfo.name) est gratuit et fourni tel quel. Il peut être interrompu ou évoluer. Pense à exporter tes données de temps en temps, dans les paramètres. Ces conditions ne retirent aucun des droits que la loi te donne.")),
        ]
        case .privacy: [
            Section(title: String(localized: "Sans compte"),
                    text: String(localized: "Ta collection, ton journal et tes notes restent sur ton téléphone. Nous ne les recevons pas.")),
            Section(title: String(localized: "Avec un compte"),
                    text: String(localized: "Notre serveur garde ton adresse e-mail, ton pseudo, ton mot de passe sous une forme illisible, tes abonnements, tes likes, tes commentaires, les joueurs que tu bloques et tes signalements. Si tu relies Steam pour tes amis, il garde aussi ton identifiant Steam.")),
            Section(title: String(localized: "Ce que voient les autres"),
                    text: String(localized: "Si ton profil est public, les autres joueurs connectés voient ta collection, tes notes, tes critiques et ton activité. Tu peux rendre ton profil privé dans les paramètres : ils ne voient plus que ton pseudo, et les likes et commentaires que tu laisses sous leurs activités. Ton adresse e-mail n'est jamais montrée.")),
            Section(title: String(localized: "La sauvegarde en ligne"),
                    text: String(localized: "Quand elle est activée, elle contient aussi ton journal, tes listes et tes notes privées. Les autres joueurs ne peuvent pas la lire. La désactiver l'efface.")),
            Section(title: String(localized: "Les suggestions de jeux"),
                    text: String(localized: "Si ton profil est public, un deuxième serveur, lui aussi à nous, reçoit ton pseudo et ta collection, sans tes critiques, pour te proposer des jeux. S'il est privé, il ne reçoit que ton pseudo. Rendre ton profil privé ou supprimer ton compte y efface tes données tout de suite ; s'il ne répond pas à ce moment-là, il les efface au plus tard 30 jours après ta dernière utilisation des suggestions.")),
            Section(title: String(localized: "Les autres services"),
                    text: String(localized: "Pour trouver les jeux et leurs images, l'app contacte RAWG, IGDB et Steam. Si tu relies PlayStation ou Steam, elle leur demande tes jeux et tes trophées. Ta connexion PlayStation reste sur ton téléphone. Ces services reçoivent les données techniques nécessaires, comme ton adresse IP, et ont leurs propres règles. Notre serveur garde aussi un journal technique (adresse IP, pages demandées) pendant quelques jours.")),
            Section(title: String(localized: "Ce que nous ne faisons pas"),
                    text: String(localized: "Pas de publicité, pas de pistage, pas de vente de données.")),
            Section(title: String(localized: "Supprimer tes données"),
                    text: String(localized: "« Supprimer mon compte », dans les paramètres, efface tout de suite ton compte et ce qui y est lié. Le serveur garde ses sept dernières copies de secours, une par jour : tes données en disparaissent donc en général au bout d'une semaine. Si un de tes textes a été signalé, nous pouvons le garder. Tu peux aussi consulter, corriger et exporter tes données dans l'app. Si tu vis dans l'Union européenne, tu peux saisir l'autorité de protection des données de ton pays.")),
        ]
        }
    }
}

struct LegalView: View {
    let page: LegalPage

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: DS.Spacing.lg) {
                Text("Mis à jour le \(LegalPage.updated.formatted(Date.FormatStyle(date: .long, time: .omitted, locale: .app)))")
                    .font(DS.Typography.caption)
                    .foregroundStyle(Color.textTertiary)

                ForEach(page.sections, id: \.title) { section in
                    VStack(alignment: .leading, spacing: DS.Spacing.xs) {
                        Text(section.title)
                            .font(DS.Typography.title3)
                            .foregroundStyle(Color.textPrimary)
                            .accessibilityAddTraits(.isHeader)
                        Text(section.text)
                            .font(DS.Typography.body)
                            .foregroundStyle(Color.textSecondary)
                    }
                }

                if let email = AppInfo.contactEmail, let url = URL(string: "mailto:\(email)") {
                    VStack(alignment: .leading, spacing: DS.Spacing.xs) {
                        Text("Nous contacter")
                            .font(DS.Typography.title3)
                            .foregroundStyle(Color.textPrimary)
                        Link(email, destination: url)
                            .font(DS.Typography.body)
                            .tint(.accent)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .padding(.bottom, DS.Spacing.xxl)
        }
        .background(Color.gbDark.ignoresSafeArea())
        .navigationTitle(page.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
