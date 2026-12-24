//
//  AppInfo.swift
//  Gameboxd
//
//  The name people see. The code, the bundle identifier, the App Group and the data folders
//  keep the project's first name, Gameboxd: changing those would leave the installed app's
//  collection behind.
//

import Foundation

nonisolated enum AppInfo {
    /// Also in the project's build settings (CFBundleDisplayName) and in Gameboxd-Info.plist.
    static let name = "Kwestd"
    /// "1.0 (3)": the version, then the build number that tells TestFlight versions apart.
    static var version: String {
        let info = Bundle.main.infoDictionary
        return "\(info?["CFBundleShortVersionString"] as? String ?? "?") (\(info?["CFBundleVersion"] as? String ?? "?"))"
    }
    /// Public address for questions, reports and privacy requests, shown in the app. The App
    /// Store requires one: fill it in before the first submission. nil hides it.
    static let contactEmail: String? = nil
}
