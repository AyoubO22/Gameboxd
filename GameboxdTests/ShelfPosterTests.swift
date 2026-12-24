import SwiftUI
import XCTest
@testable import Gameboxd

@MainActor
final class ShelfPosterTests: XCTestCase {
    private func game(_ title: String, rating: Double = 0, status: GameStatus = .completed, platform: String = "PlayStation 5") -> Game {
        Game(title: title, developer: "", platform: platform, releaseYear: "2020", coverColor: .gray, rating: rating, status: status)
    }

    func testFavouritesThenGamesInProgressStandFaceOut() {
        let favourite = game("Favori", rating: 3)
        let playing = game("En cours", status: .playing)
        let best = game("Meilleur", rating: 5)
        let layout = ShelfPosterLayout(games: [game("Autre", rating: 2), best, playing, favourite], favorites: [favourite])
        XCTAssertEqual(layout.faceOut.map(\.title), ["Favori", "En cours", "Meilleur"])
        XCTAssertEqual(layout.shelves.map { $0.faceOut.map(\.title) }, [["Autre"]])
        XCTAssertEqual(layout.hidden, 0)
    }

    func testABigCollectionFillsTwoRowsAndCountsTheRest() {
        let games = (0..<200).map { game("Jeu \($0)", rating: 3) }
        let layout = ShelfPosterLayout(games: games, favorites: [])
        XCTAssertEqual(layout.shelves.count, 2)
        for row in layout.shelves {
            XCTAssertTrue(row.faceOut.isEmpty)
            XCTAssertLessThanOrEqual(ShelfPosterLayout.spinesWidth(row.spines), ShelfPosterLayout.size.width - ShelfPosterLayout.margin * 2)
        }
        XCTAssertEqual(layout.faceOut.count + layout.shelves.flatMap(\.games).count + layout.hidden, 200)
        XCTAssertGreaterThan(layout.hidden, 0)
    }

    func testAnAverageCollectionFillsBothShelves() {
        let games = (0..<29).map { game("Jeu \($0)", rating: 3) }
        let layout = ShelfPosterLayout(games: games, favorites: [])
        XCTAssertEqual(layout.shelves.map(\.games.count), [13, 13])
        for row in layout.shelves {
            XCTAssertFalse(row.faceOut.isEmpty)
            let cases = row.faceOut.reduce(0) { $0 + Shelf.faceOutGap + ShelfPosterLayout.frontSize($1).width }
            XCTAssertLessThanOrEqual(ShelfPosterLayout.spinesWidth(row.spines) + cases, ShelfPosterLayout.size.width - ShelfPosterLayout.margin * 2)
        }
        XCTAssertEqual(layout.hidden, 0)
        XCTAssertEqual(Set(layout.faceOut.map(\.id) + layout.shelves.flatMap(\.games).map(\.id)).count, 29)
    }

    /// The tallest cases (PC) on every shelf must still leave room for the title and the footer.
    func testTheTallestCasesFitOnThePage() {
        let games = (0..<200).map { game("Jeu \($0)", platform: "PC") }
        let layout = ShelfPosterLayout(games: games, favorites: [])
        let pc = PlatformBand(platform: "PC")
        let front = CaseFront(kind: pc.kind, mm: ShelfPosterLayout.coverWidth / 135).size.height
        let used = ShelfPosterLayout.header + ShelfPosterLayout.footer
            + ShelfPosterLayout.rowHeight(tallest: front, seat: Shelf.faceOutSeat)
            + 2 * ShelfPosterLayout.rowHeight(tallest: pc.caseHeight, seat: Shelf.spineSeat)
        XCTAssertEqual(layout.shelves.count, 2)
        XCTAssertLessThanOrEqual(used, ShelfPosterLayout.size.height)
    }

    func testThePictureHasTheSizeOfAStory() throws {
        let layout = ShelfPosterLayout(games: [game("Seul")], favorites: [])
        let renderer = ImageRenderer(content: ShelfPoster(layout: layout, title: "Mon étagère", facts: "1 jeu"))
        renderer.scale = 1080 / ShelfPosterLayout.size.width
        let picture = try XCTUnwrap(renderer.cgImage)
        XCTAssertEqual(picture.width, 1080)
        XCTAssertEqual(Double(picture.height), 1920, accuracy: 2)
    }
}
