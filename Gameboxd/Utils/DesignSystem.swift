import SwiftUI
import CoreText

// MARK: - Design Tokens
// Single source of truth for all visual constants.
// Never hardcode colors, spacing, or radii elsewhere.

enum DS {

    // MARK: - Spacing (8pt grid)
    enum Spacing {
        static let xxs: CGFloat = 4
        static let xs: CGFloat = 8
        static let sm: CGFloat = 12
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
        static let xxl: CGFloat = 48
    }

    // MARK: - Corner Radius
    enum Radius {
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let xl: CGFloat = 20
        static let full: CGFloat = 999
    }

    // MARK: - Typography
    // Big Shoulders (the case spines' condensed face) for titles and big numbers, system sans
    // for reading text. Everything scales with
    // Dynamic Type (sizes go through UIFontMetrics, and the presets are computed so a
    // size change is picked up on the next render), except type printed on cases
    // (spinePrint, PEGI): print is a fixed size.
    enum Typography {
        private static func scaled(_ size: CGFloat, _ style: Font.TextStyle) -> CGFloat {
            UIFontMetrics(forTextStyle: style.uiKit).scaledValue(for: size)
        }
        /// Titles and big numbers: Big Shoulders, the condensed poster face of the case spines,
        /// now on every title too (Letterboxd's and game boxes' poster type, not a system UI look).
        /// Condensed, so drawn 1.2× larger than the size asked to keep the same presence.
        static func display(_ size: CGFloat, weight: Font.Weight = .bold, relativeTo style: Font.TextStyle = .largeTitle) -> Font {
            spinePrint((scaled(size, style) * 1.2).rounded(), weight: posterWeight(weight))
        }

        /// Big Shoulders' weight axis for a SwiftUI weight: nothing lighter than SemiBold (600)
        /// for titles, Black (900) for the heaviest.
        static func posterWeight(_ weight: Font.Weight) -> CGFloat {
            switch weight {
            case .black, .heavy: return 900
            case .bold: return 800
            case .semibold: return 700
            default: return 600
            }
        }

        /// The same face for UIKit (navigation bar titles), scaled for Dynamic Type.
        static func posterUIFont(_ size: CGFloat, weight: CGFloat, style: UIFont.TextStyle) -> UIFont {
            let attributes: [String: Any] = [
                kCTFontNameAttribute as String: "BigShouldersDisplay-Thin",
                kCTFontVariationAttribute as String: [NSNumber(value: 0x7767_6874): NSNumber(value: Double(weight))],
            ]
            let descriptor = CTFontDescriptorCreateWithAttributes(attributes as CFDictionary)
            let font = CTFontCreateWithFontDescriptor(descriptor, size, nil) as UIFont
            return UIFontMetrics(forTextStyle: style).scaledFont(for: font)
        }
        static func text(_ size: CGFloat, weight: Font.Weight = .regular, relativeTo style: Font.TextStyle = .body) -> Font {
            .system(size: scaled(size, style), weight: weight)
        }
        /// Type printed on a case spine: Big Shoulders at a fixed size (print doesn't follow
        /// Dynamic Type), its weight axis set through Core Text since `.weight()` isn't
        /// documented to drive a variable font's axis. 900 is Black.
        static func spinePrint(_ size: CGFloat, weight: CGFloat = 900) -> Font {
            let key = SpinePrintKey(size: size, weight: weight)
            if let font = spinePrintFonts[key] { return font }
            let attributes: [String: Any] = [
                kCTFontNameAttribute as String: "BigShouldersDisplay-Thin",
                kCTFontVariationAttribute as String: [NSNumber(value: 0x7767_6874): NSNumber(value: Double(weight))], // 'wght'
            ]
            let descriptor = CTFontDescriptorCreateWithAttributes(attributes as CFDictionary)
            let font = Font(CTFontCreateWithFontDescriptor(descriptor, size, nil))
            spinePrintFonts[key] = font
            return font
        }

        /// A shelf asks for a handful of sizes, once per spine built while scrolling: each
        /// variable-font instance is made once, and spines share it.
        private static var spinePrintFonts: [SpinePrintKey: Font] = [:]

        static var largeTitle: Font { display(34) }
        static var title: Font { display(24, relativeTo: .title2) }
        static var title3: Font { display(20, weight: .semibold, relativeTo: .title3) }
        static var headline: Font { text(17, weight: .semibold, relativeTo: .headline) }
        static var bodyLarge: Font { text(17) }
        static var body: Font { text(15, relativeTo: .subheadline) }
        static var bodyMedium: Font { text(15, weight: .semibold, relativeTo: .subheadline) }
        static var caption: Font { text(13, relativeTo: .caption) }
        static var captionMedium: Font { text(13, weight: .semibold, relativeTo: .caption) }
        static var micro: Font { text(11, relativeTo: .caption2) }
        /// Tiny icons next to text (stars, status glyphs). 9 pt floor: 8 pt drops below legibility.
        static var glyph: Font { text(9, weight: .semibold, relativeTo: .caption2) }

        /// Big numbers (hours, counts).
        static var stat: Font { display(32, relativeTo: .title) }
        /// Small data labels. Sentence case, no monospace.
        static var label: Font { text(12, weight: .semibold, relativeTo: .caption2) }
        /// Month / section dividers: small caps, wide tracking. Pair with `.tracking(1.2)`.
        static var overline: Font { text(12, weight: .bold, relativeTo: .caption2) }
    }

    // MARK: - Motion
    // One feel everywhere: quick and lively, settling without wobble.
    enum Motion {
        /// Taps, selections, toggles.
        static let snappy = Animation.spring(response: 0.3, dampingFraction: 0.82)
        /// Things arriving: confirmations, sections fading in.
        static let lively = Animation.spring(response: 0.45, dampingFraction: 0.72)
        /// Gap between sections appearing one after another.
        static let stagger: Double = 0.06
    }

    // MARK: - Semantic Colors
    enum Colors {
        static let success = Color(hex: "3DDC84")   // vert « En cours »
        static let warning = Color(hex: "F5B942")   // jaune étoiles / backlog
        static let error = Color(hex: "FF5A4E")

        // Metacritic-style score color
        static func score(_ value: Int) -> Color {
            if value >= 75 { return success }
            if value >= 50 { return warning }
            return error
        }
    }
}

// MARK: - Reusable View Modifiers

struct CardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(DS.Spacing.md)
            .background(Color.surfacePrimary)
            .clipShape(RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous)
                    .stroke(LinearGradient.edgeLight, lineWidth: 1)
            )
    }
}

extension LinearGradient {
    /// A surface's rim catching light from above: brighter on top, fading to a hairline.
    static let edgeLight = LinearGradient(colors: [.white.opacity(0.14), .white.opacity(0.04)],
                                          startPoint: .top, endPoint: .bottom)
    /// The accent with its second voice: selected pills, progress, glows.
    static let accentSheen = LinearGradient(colors: [.accent, .accentGlow],
                                            startPoint: .topLeading, endPoint: .bottomTrailing)
}

/// A screen's backdrop: ink, with the accent and its second voice glowing from the top
/// corners like a shop's neon on a dark wall. Static (no timeline), so it costs nothing
/// while scrolling.
struct AmbientBackdrop: View {
    /// Defaults to the app's accent; a screen can pass its own (the profile's colour).
    var tint: Color = .accent
    var glow: Color = .accentGlow

    var body: some View {
        MeshGradient(width: 3, height: 3, points: [
            [0, 0], [0.5, 0], [1, 0],
            [0, 0.42], [0.55, 0.38], [1, 0.45],
            [0, 1], [0.5, 1], [1, 1],
        ], colors: [
            tint.opacity(0.30), Color.gbDark.mix(with: tint, by: 0.08), glow.opacity(0.22),
            Color.gbDark, Color.gbDark, Color.gbDark.mix(with: glow, by: 0.05),
            Color.gbDark, Color.gbDark, Color.gbDark,
        ])
        .background(Color.gbDark)
        .ignoresSafeArea()
    }
}

/// Sections slide up and fade in one after another on first display, then stay put.
struct AppearEffect: ViewModifier {
    let order: Int
    @State private var shown = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func body(content: Content) -> some View {
        content
            .opacity(shown || reduceMotion ? 1 : 0)
            .offset(y: shown || reduceMotion ? 0 : 18)
            .onAppear {
                guard !shown else { return }
                withAnimation(DS.Motion.lively.delay(Double(order) * DS.Motion.stagger)) { shown = true }
            }
    }
}

/// Cases in a horizontal rack turn and shrink a little as they leave the edges,
/// like boxes in a bin seen from the aisle.
struct RackScrollEffect: ViewModifier {
    func body(content: Content) -> some View {
        content.scrollTransition(.interactive, axis: .horizontal) { view, phase in
            view
                .scaleEffect(phase.isIdentity ? 1 : 0.9, anchor: .bottom)
                .opacity(phase.isIdentity ? 1 : 0.6)
                .rotation3DEffect(.degrees(phase.value * -14), axis: (x: 0, y: 1, z: 0), perspective: 0.6)
        }
    }
}


/// Covers sink a little under the finger, then the zoom transition takes over.
struct PressableCardStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .brightness(configuration.isPressed ? -0.06 : 0)
            .animation(DS.Motion.snappy, value: configuration.isPressed)
    }
}

extension View {
    func cardStyle() -> some View {
        modifier(CardStyle())
    }

    /// Fade-and-rise on first display; `order` staggers sections down a screen.
    func appearEffect(order: Int = 0) -> some View {
        modifier(AppearEffect(order: order))
    }

    /// For each case in a horizontal shelf.
    func rackScrollEffect() -> some View {
        modifier(RackScrollEffect())
    }
}

// MARK: - Reusable Components

struct SectionHeader: View {
    let title: String
    var subtitle: String? = nil
    var trailing: String? = nil
    var trailingAction: (() -> Void)? = nil

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(DS.Typography.title)
                    .foregroundStyle(Color.textPrimary)

                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(DS.Typography.caption)
                        .foregroundStyle(Color.textSecondary)
                }
            }

            Spacer()

            if let trailing = trailing {
                Button(action: { trailingAction?() }) {
                    Text(trailing)
                        .font(DS.Typography.captionMedium)
                        .foregroundStyle(Color.accent)
                }
            }
        }
    }
}

struct EmptyState: View {
    let icon: String
    let title: String
    var message: String? = nil
    /// The one thing to do about it, as a button (a sentence telling where to go is not enough).
    var actionTitle: String? = nil
    var actionIcon = "magnifyingglass"
    var action: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: DS.Spacing.md) {
            Spacer()

            Image(systemName: icon)
                .font(.system(size: 48, weight: .light))
                .foregroundStyle(Color.textTertiary)

            Text(title)
                .font(DS.Typography.headline)
                .foregroundStyle(Color.textSecondary)

            if let message = message {
                Text(message)
                    .font(DS.Typography.body)
                    .foregroundStyle(Color.textTertiary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, DS.Spacing.xl)
            }

            if let actionTitle, let action {
                Button(action: action) {
                    Label(actionTitle, systemImage: actionIcon)
                        .font(DS.Typography.headline)
                        .foregroundStyle(Color.gbDark)
                        .padding(.horizontal, DS.Spacing.md)
                        .frame(height: 44)
                }
                .buttonStyle(.glassProminent)
                .tint(.accent)
                .padding(.top, DS.Spacing.xs)
            }

            Spacer()
        }
        .frame(maxWidth: .infinity)
    }
}

struct TagPill: View {
    let label: String
    var icon: String? = nil
    var isSelected: Bool = false
    var tint: Color = .accent
    var onRemove: (() -> Void)? = nil

    var body: some View {
        HStack(spacing: DS.Spacing.xxs) {
            if let icon = icon {
                Image(systemName: icon)
                    .font(DS.Typography.micro)
            }

            Text(label)
                .font(DS.Typography.captionMedium)

            if let onRemove = onRemove {
                Button(action: onRemove) {
                    Image(systemName: "xmark")
                        .font(.system(size: 8, weight: .bold))
                }
                .accessibilityLabel("Retirer")
            }
        }
        .padding(.horizontal, DS.Spacing.sm)
        .padding(.vertical, DS.Spacing.xs)
        .background(isSelected ? tint.opacity(0.16) : Color.surfacePrimary)
        .foregroundStyle(isSelected ? tint : Color.textSecondary)
        .clipShape(Capsule())
        .overlay(
            Capsule().stroke(isSelected ? tint.opacity(0.4) : Color.gbBorder, lineWidth: 1)
        )
    }
}

struct MetricCard: View {
    let value: String
    let label: String
    let icon: String
    var tint: Color = .accent
    var compact: Bool = false

    var body: some View {
        VStack(spacing: DS.Spacing.xs) {
            Image(systemName: icon)
                .font(DS.Typography.bodyLarge)
                .foregroundStyle(tint)

            Text(value)
                .font(compact ? DS.Typography.headline.monospacedDigit() : DS.Typography.stat)
                .foregroundStyle(Color.textPrimary)

            Text(label)
                .font(DS.Typography.caption)
                .foregroundStyle(Color.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, compact ? DS.Spacing.sm : DS.Spacing.md)
        .background(Color.surfacePrimary)
        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous)
                .stroke(LinearGradient.edgeLight, lineWidth: 1)
        )
    }
}

struct PrimaryButton: View {
    let title: String
    var icon: String? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: DS.Spacing.xs) {
                if let icon = icon {
                    Image(systemName: icon)
                }
                Text(title)
                    .fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, DS.Spacing.md)
            .background(LinearGradient.accentSheen)
            .foregroundStyle(Color.gbDark)
            .clipShape(RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous))
        }
    }
}

/// Capsule-row segmented control replacing native `.pickerStyle(.segmented)`,
/// which doesn't take the app's colors. Preserves selection semantics for
/// VoiceOver via `.isSelected`.
struct PillSegmentedControl<T: Hashable>: View {
    let options: [T]
    @Binding var selection: T
    let label: (T) -> String

    @Namespace private var namespace

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: DS.Spacing.xs) {
                ForEach(options, id: \.self) { option in
                    let isSelected = option == selection
                    Button(action: {
                        withAnimation(DS.Motion.snappy) {
                            selection = option
                        }
                    }) {
                        Text(label(option))
                            .font(DS.Typography.captionMedium)
                            .foregroundStyle(isSelected ? Color.gbDark : Color.textSecondary)
                            .padding(.horizontal, DS.Spacing.sm)
                            .padding(.vertical, DS.Spacing.xs)
                            .background {
                                if isSelected {
                                    Capsule()
                                        .fill(LinearGradient.accentSheen)
                                        .matchedGeometryEffect(id: "pillSegment", in: namespace)
                                } else {
                                    Capsule()
                                        .stroke(Color.gbBorder, lineWidth: 1)
                                }
                            }
                    }
                    .accessibilityAddTraits(isSelected ? .isSelected : [])
                }
            }
            .padding(.horizontal, 1)
        }
    }
}

private extension Font.TextStyle {
    var uiKit: UIFont.TextStyle {
        switch self {
        case .largeTitle: return .largeTitle
        case .title: return .title1
        case .title2: return .title2
        case .title3: return .title3
        case .headline: return .headline
        case .subheadline: return .subheadline
        case .callout: return .callout
        case .footnote: return .footnote
        case .caption: return .caption1
        case .caption2: return .caption2
        default: return .body
        }
    }
}

/// A spine font's size and weight, to make each variable-font instance once (DS.Typography.spinePrint).
private struct SpinePrintKey: Hashable {
    let size: CGFloat
    let weight: CGFloat
}
