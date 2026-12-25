import XCTest
@testable import Gameboxd

@MainActor
final class RecommendationTests: XCTestCase {
    private func remote(_ title: String, rating: Double = 0) -> RemoteLibraryGame {
        RemoteLibraryGame(owner: UUID(), game: Game(title: title, developer: "", platform: "PC", releaseYear: "2020",
                                                    coverColor: .gray, rating: rating, status: .completed))
    }

    private func shelf(isPersonal: Bool = true, because: [String] = [], date: Date = Date()) -> RecommendationShelf {
        RecommendationShelf(date: date, library: "a", isPersonal: isPersonal, because: because, games: [])
    }

    func testServerAnswerDecodes() throws {
        let json = #"{"strategy":"COLLABORATIVE","games":[{"game_id":7,"title":"Celeste","genres":["Indie"],"because":"Hades"},{"game_id":8,"title":"Portal","genres":[],"because":null}]}"#
        let answer = try JSONDecoder().decode(Recommendations.self, from: Data(json.utf8))
        XCTAssertEqual(answer.games.map(\.title), ["Celeste", "Portal"])
        XCTAssertEqual(answer.games.map(\.because), ["Hades", nil])
    }

    func testAnEmptyCollectionIsStillSent() {
        XCTAssertEqual(RecommendationService.batches([]), [[]])   // it erases the server's copy
        let games = (0..<5).map { remote("Game \($0)") }
        XCTAssertEqual(RecommendationService.batches(games, size: 2).map(\.count), [2, 2, 1])
    }

    func testFingerprintFollowsTheCollectionNotItsOrder() {
        let a = remote("Hades"), b = remote("Celeste")
        XCTAssertEqual(RecommendationService.fingerprint([a, b]), RecommendationService.fingerprint([b, a]))
        var rated = a
        rated.rating = 5
        XCTAssertNotEqual(RecommendationService.fingerprint([a, b]), RecommendationService.fingerprint([rated, b]))
    }

    func testShelfExpires() {
        XCTAssertTrue(shelf().isCurrent(for: "a"))
        XCTAssertFalse(shelf().isCurrent(for: "b"))
        XCTAssertFalse(shelf(date: Date(timeIntervalSinceNow: -7 * 3600)).isCurrent(for: "a"))
    }

    func testSubtitleOnlyClaimsWhatIsTrue() {
        XCTAssertTrue(shelf(because: ["Hades", "Celeste", "Portal"]).subtitle.contains("Hades"))
        XCTAssertFalse(shelf(because: ["Hades", "Celeste", "Portal"]).subtitle.contains("Portal"))
        XCTAssertFalse(shelf(isPersonal: false, because: ["Hades"]).subtitle.contains("Hades"))
    }
}
