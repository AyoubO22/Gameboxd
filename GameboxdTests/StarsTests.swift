import XCTest
@testable import Gameboxd

@MainActor
final class StarsTests: XCTestCase {
    private func value(at x: CGFloat, halves: Bool = true) -> Double {
        Stars.value(at: x, size: 30, spacing: 4, halves: halves)
    }

    func testTheLeftHalfOfAStarIsAHalf() {
        XCTAssertEqual(value(at: 5), 0.5)
        XCTAssertEqual(value(at: 20), 1)
        XCTAssertEqual(value(at: 34 * 3 + 5), 3.5)
        XCTAssertEqual(value(at: 34 * 3 + 32), 4)     // the gap belongs to the star before it
        XCTAssertEqual(value(at: 5, halves: false), 1)
    }

    func testSlidingPastTheEndsStaysOnTheScale() {
        XCTAssertEqual(value(at: -40), 0.5)
        XCTAssertEqual(value(at: 900), 5)
    }

    func testTextUsesTheInterfaceLanguage() {
        XCTAssertEqual(Stars.text(4), "4")
        let point = Locale.app.decimalSeparator ?? "."
        XCTAssertEqual(Stars.text(4.5), "4\(point)5")
        XCTAssertEqual(Stars.average(4), "4\(point)0")
        XCTAssertEqual(Stars.plain(3.5), "★★★½")
        XCTAssertEqual(Stars.symbol(4, rating: 3.5), "star.leadinghalf.filled")
        XCTAssertEqual(Stars.symbol(5, rating: 3.5), "star")
    }

    /// Collections saved before half stars hold whole numbers.
    func testAnOldWholeRatingStillOpens() throws {
        let game = Game(title: "T", developer: "", platform: "PC", releaseYear: "2020", coverColor: .gray, rating: 4)
        var json = try XCTUnwrap(JSONSerialization.jsonObject(with: JSONEncoder().encode(game)) as? [String: Any])
        json["rating"] = Int(4)
        let old = try JSONDecoder().decode(Game.self, from: JSONSerialization.data(withJSONObject: json))
        XCTAssertEqual(old.rating, 4)
    }
}
