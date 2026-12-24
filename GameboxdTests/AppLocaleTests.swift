import XCTest
@testable import Gameboxd

/// CI runs the tests in French; on a Mac they follow the simulator's language.
final class AppLocaleTests: XCTestCase {
    private var isFrench: Bool { Bundle.main.preferredLocalizations.first == "fr" }

    func testMonthsAreInTheInterfaceLanguage() throws {
        let date = try XCTUnwrap(Calendar.current.date(from: DateComponents(year: 2026, month: 12, day: 15)))
        XCTAssertEqual(date.monthTitle, isFrench ? "Décembre 2026" : "December 2026")
    }

    /// Raw values are looked up at run time, so the compiler can't list them for CI's check.
    @MainActor
    func testEveryLabelIsInEnglish() throws {
        let english = try XCTUnwrap(Bundle.main.path(forResource: "en", ofType: "lproj").flatMap(Bundle.init(path:)))
        let labels = GameStatus.allCases.map(\.rawValue) + BacklogPriority.allCases.filter { $0 != .medium }.map(\.rawValue)
            + GameDifficulty.allCases.map(\.rawValue) + MoodTag.allCases.map(\.rawValue)
            + AchievementCategory.allCases.map(\.rawValue) + LibraryView.SortOption.allCases.map(\.rawValue)
            + DiaryView.DiaryViewMode.allCases.map(\.rawValue) + SocialView.Tab.allCases.map(\.rawValue)
            + ShareCardView.ShareCardStyle.allCases.map(\.rawValue) + StatisticsView.StatPeriod.allCases.map(\.rawValue)
            + StatisticsView.ChartType.allCases.map(\.rawValue)
        for label in labels {
            XCTAssertNotEqual(english.localizedString(forKey: label, value: "∅", table: nil), "∅", label)
        }
        XCTAssertEqual(english.localizedString(forKey: "Terminé", value: nil, table: nil), "Finished")
    }

    @MainActor
    func testCountsAgree() {
        XCTAssertEqual(String(localized: "\(1) jeux"), isFrench ? "1 jeu" : "1 game")
        XCTAssertEqual(String(localized: "\(3) jeux"), isFrench ? "3 jeux" : "3 games")
    }
}
