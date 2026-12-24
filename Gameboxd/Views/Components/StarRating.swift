//
//  StarRating.swift
//  Gameboxd
//
//  Ratings from half a star to five: the control to set one, and the row that shows one.
//

import SwiftUI

/// What a rating looks like, and what a touch on the stars means.
nonisolated enum Stars {
    static let count = 5

    static func symbol(_ star: Int, rating: Double) -> String {
        if rating >= Double(star) { return "star.fill" }
        return isLit(star, rating: rating) ? "star.leadinghalf.filled" : "star"
    }

    /// Whether this star is at least half full.
    static func isLit(_ star: Int, rating: Double) -> Bool {
        rating >= Double(star) - 0.5
    }

    /// The rating under a touch, `x` points from the leading edge of the row.
    /// Left half of a star: a half. Right half, or the gap after it: the whole star.
    static func value(at x: CGFloat, size: CGFloat, spacing: CGFloat, halves: Bool) -> Double {
        let unit = size + spacing
        let index = min(max(Int((x / unit).rounded(.down)), 0), count - 1)
        let isLeftHalf = x - CGFloat(index) * unit < size / 2
        return Double(index) + (halves && isLeftHalf ? 0.5 : 1)
    }

    /// "4" or "4,5".
    static func text(_ rating: Double) -> String {
        rating.formatted(.number.precision(.fractionLength(0...1)).locale(.app))
    }

    /// "4,3": an average always shows its decimal.
    static func average(_ rating: Double) -> String {
        rating.formatted(.number.precision(.fractionLength(1)).locale(.app))
    }

    static func spoken(_ rating: Double) -> String {
        rating >= 2 ? String(localized: "\(text(rating)) étoiles sur \(count)") : String(localized: "\(text(rating)) étoile sur \(count)")
    }

    /// "★★★★½", for shared text.
    static func plain(_ rating: Double) -> String {
        let whole = Int(rating)
        return String(repeating: "★", count: whole) + (rating - Double(whole) >= 0.5 ? "½" : "")
    }
}

/// The control: tap a star (its left half for a half star) or slide along the row.
/// Tapping the current rating clears it.
struct StarRating: View {
    @Binding var rating: Double
    var size: CGFloat = 20
    var halves = true

    /// The value under a sliding finger. Only the one it lifts from is kept, so followers
    /// aren't told "half a star" on the way to five.
    @GestureState private var sliding: Double?

    private let spacing: CGFloat = 4
    private var shown: Double { sliding ?? rating }
    private var step: Double { halves ? 0.5 : 1 }

    init(rating: Binding<Double>, size: CGFloat = 20) {
        _rating = rating
        self.size = size
    }

    /// Whole stars only (the detailed ratings).
    init(wholeStars rating: Binding<Int>, size: CGFloat = 20) {
        _rating = Binding(get: { Double(rating.wrappedValue) }, set: { rating.wrappedValue = Int($0) })
        self.size = size
        halves = false
    }

    var body: some View {
        HStack(spacing: spacing) {
            ForEach(1...Stars.count, id: \.self) { star in
                let lit = Stars.isLit(star, rating: shown)
                Image(systemName: Stars.symbol(star, rating: shown))
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: size, height: size)
                    .foregroundStyle(lit ? Color.accent : Color.textTertiary)
                    .scaleEffect(lit ? 1.1 : 1)
            }
        }
        .animation(.spring(response: 0.2, dampingFraction: 0.6), value: shown)
        .contentShape(Rectangle().inset(by: -8))
        .gesture(SpatialTapGesture().onEnded { touch in
            let touched = stars(at: touch.location.x)
            rating = touched == rating ? 0 : touched
        })
        // Sideways only, so the page still scrolls when a finger lands on the stars.
        .gesture(DragGesture(minimumDistance: 12)
            .updating($sliding) { drag, sliding, _ in
                if isSideways(drag) { sliding = stars(at: drag.location.x) }
            }
            .onEnded { drag in
                if isSideways(drag) { rating = stars(at: drag.location.x) }
            })
        .sensoryFeedback(.selection, trigger: shown)
        .accessibilityElement()
        .accessibilityLabel("Note")
        .accessibilityValue(rating > 0 ? Stars.spoken(rating) : String(localized: "Pas encore noté"))
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment: rating = min(rating + step, Double(Stars.count))
            case .decrement: rating = max(rating - step, 0)
            @unknown default: break
            }
        }
    }

    private func isSideways(_ drag: DragGesture.Value) -> Bool {
        abs(drag.translation.width) > abs(drag.translation.height)
    }

    private func stars(at x: CGFloat) -> Double {
        Stars.value(at: x, size: size, spacing: spacing, halves: halves)
    }
}

/// A rating, read-only.
struct StarRow: View {
    let rating: Double
    var size: CGFloat = 9
    var tint: Color = DS.Colors.warning

    var body: some View {
        HStack(spacing: 2) {
            ForEach(1...Stars.count, id: \.self) { star in
                let lit = Stars.isLit(star, rating: rating)
                Image(systemName: lit ? Stars.symbol(star, rating: rating) : "star.fill")
                    .foregroundStyle(lit ? tint : Color.surfaceSecondary)
            }
        }
        .font(.system(size: size))
        .accessibilityElement()
        .accessibilityLabel(Stars.spoken(rating))
    }
}

#Preview {
    @Previewable @State var rating = 3.5
    VStack(spacing: 20) {
        StarRating(rating: $rating, size: 32)
        StarRow(rating: rating, size: 14)
    }
    .padding()
    .background(Color.gbDark)
}
