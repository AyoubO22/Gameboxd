import XCTest
@testable import Gameboxd

final class AppLocaleTests: XCTestCase {
    func testMonthsAreInFrenchWhateverThePhoneLanguage() throws {
        let date = try XCTUnwrap(Calendar.current.date(from: DateComponents(year: 2026, month: 12, day: 15)))
        XCTAssertEqual(date.monthTitle, "Décembre 2026")
    }
}
