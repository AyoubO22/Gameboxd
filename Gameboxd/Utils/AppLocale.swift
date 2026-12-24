//
//  AppLocale.swift
//  Gameboxd
//
//  The language dates and numbers are written in: the interface's, not the phone's, so a
//  German iPhone, which gets the English interface, doesn't show "Dezember 2026" in it.
//

import Foundation

extension Locale {
    nonisolated static let app: Locale = {
        let language = Bundle.main.preferredLocalizations.first ?? "en"
        // The phone's own locale when it speaks the interface's language: it knows the region.
        if Locale.current.language.languageCode?.identifier == language { return .current }
        return Locale(identifier: language == "fr" ? "fr_FR" : "en_US")
    }()
}

extension Date {
    /// "Décembre 2026", for titles.
    nonisolated var monthTitle: String {
        formatted(.dateTime.month(.wide).year().locale(.app)).capitalized(with: .app)
    }
}
