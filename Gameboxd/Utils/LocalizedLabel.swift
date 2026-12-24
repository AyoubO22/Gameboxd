//
//  LocalizedLabel.swift
//  Gameboxd
//
//  The interface's texts are written in French in the code; Localizable.xcstrings holds the
//  English ones. `scripts/check-translations.py`, run by CI, lists the texts it misses.
//

import Foundation

/// An enum whose raw value is its French name, which is also what gets saved: raw values never
/// change, and `label` is what people read. These texts are in the catalog as manual entries.
protocol LocalizedLabel: RawRepresentable where RawValue == String {}

extension LocalizedLabel {
    var label: String { String(localized: String.LocalizationValue(rawValue)) }
}
