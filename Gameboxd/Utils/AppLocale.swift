//
//  AppLocale.swift
//  Gameboxd
//
//  The language dates are written in: the interface's (French), not the phone's, so an
//  English iPhone doesn't show "December 2026" in the middle of French text.
//

import Foundation

extension Locale {
    nonisolated static let app = Locale(identifier: "fr_FR")
}

extension Date {
    /// "Décembre 2026", for titles.
    nonisolated var monthTitle: String {
        formatted(.dateTime.month(.wide).year().locale(.app)).capitalized(with: .app)
    }
}
