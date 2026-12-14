import SwiftUI

extension Color {
    // Palette « nuit d'arcade » : noir encre légèrement violacé, un seul accent volt.
    // Pistes Inspicado : Letterboxd (fond sombre, l'affiche fait la couleur, accents vifs
    // et rares), Apple Books / Spotify (la page prend la couleur de la jaquette).
    static let gbVolt = Color(hex: "C6FF3D")       // volt : actions, sélection (texte foncé dessus)
    static let gbDark = Color(hex: "0A0A10")       // encre : fond
    static let gbCard = Color(hex: "15151D")       // surfaces
    static let gbSurface2 = Color(hex: "1F1F2A")   // surfaces imbriquées
    static let gbBorder = Color.white.opacity(0.08) // séparateurs : un filet, pas un trait

    static let gbTextSecondary = Color(hex: "A3A3B5")

    // MARK: - Semantic Design System Colors
    // `Color.accent` is generated from AccentColor.colorset (volt C6FF3D).
    /// Second voice of the accent, only in gradients (glows, the selected pill's sheen).
    static let accentGlow = Color(hex: "5CF2B4")
    static let textPrimary = Color(hex: "F5F5FA")
    static let textSecondary = Color.gbTextSecondary
    static let textTertiary = Color(hex: "8A8A9E")    // ≥ 5:1 on gbDark, ≥ 4.6:1 on gbCard (WCAG AA)
    static let surfacePrimary = Color.gbCard
    static let surfaceSecondary = Color.gbSurface2
    static let separator = Color.gbBorder
    
    // MARK: - Hex Conversion (pour Codable)
    
    /// Crée une couleur à partir d'un code hex
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 128, 128, 128) // Gris par défaut
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
    
    /// Convertit la couleur en code hex ARGB (8 chiffres).
    /// Les composantes sont clampées à [0, 1] pour rester valides même avec des
    /// couleurs wide-gamut (P3) dont les composantes peuvent dépasser 1.0, et
    /// l'alpha est conservé pour un round-trip fidèle avec `init(hex:)`.
    func toHex() -> String {
        let uiColor = UIColor(self)
        var r: CGFloat = 0
        var g: CGFloat = 0
        var b: CGFloat = 0
        var a: CGFloat = 0
        // getRed renvoie false pour certains espaces colorimétriques (motifs,
        // niveaux de gris non convertis) : on retombe alors sur un gris opaque.
        guard uiColor.getRed(&r, green: &g, blue: &b, alpha: &a) else {
            return "FF808080"
        }
        func channel(_ value: CGFloat) -> Int {
            Int((max(0, min(1, value)) * 255).rounded())
        }
        return String(format: "%02X%02X%02X%02X", channel(a), channel(r), channel(g), channel(b))
    }
}

// MARK: - Metacritic Color Helper (global)
func metacriticColor(_ score: Int) -> Color {
    DS.Colors.score(score)
}
