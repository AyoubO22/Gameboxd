import XCTest
@testable import Gameboxd

@MainActor
final class OnlineBackupTests: XCTestCase {
    private func filledStore() -> GameStore {
        let store = makeIsolatedStore()
        var game = Game(title: "Hades", developer: "Supergiant", platform: "PC", releaseYear: "2020", coverColor: .red,
                        rating: 5, subRatings: SubRatings(story: 4, gameplay: 5, graphics: 4, sound: 5), status: .playing,
                        description: "Long text", screenshotURLs: ["https://media.rawg.io/a.jpg"], notes: "Secret note")
        game.playTimeMinutes = 90
        store.myGames = [game]
        store.playSessions = [PlaySession(gameId: game.id, gameTitle: game.title, gameCoverURL: nil, gameCoverColor: .red, duration: 90)]
        store.gameLists[0].gameIds = [game.id]
        store.customTags = [CustomTag(name: "Coop", colorHex: "2ECC71", icon: "person")]
        store.userProfile.bio = "Roguelikes"
        store.userProfile.yearlyGoal = 33
        return store
    }

    func testANewPhoneGetsEverythingBack() throws {
        let old = filledStore()
        let packed = try BackupContent(store: old).packed()

        let new = makeIsolatedStore()
        new.userProfile.username = "ayoub"
        new.merge(try BackupContent(packed: packed))

        XCTAssertEqual(new.myGames.first?.notes, "Secret note")
        XCTAssertEqual(new.myGames.first?.subRatings, old.myGames.first?.subRatings)
        XCTAssertEqual(new.myGames.first?.playTimeMinutes, 90) // sessions aren't counted twice
        XCTAssertEqual(new.playSessions, old.playSessions)
        XCTAssertEqual(Set(new.gameLists), Set(old.gameLists)) // the starting lists aren't doubled
        XCTAssertEqual(new.customTags, old.customTags)
        XCTAssertEqual(new.userProfile.yearlyGoal, 33)
        XCTAssertEqual(new.userProfile.username, "ayoub") // the session's own name stays
    }

    func testMergingNeverReplacesWhatThePhoneHas() throws {
        let store = filledStore()
        let backup = try BackupContent(packed: BackupContent(store: store).packed())
        store.myGames[0].notes = "Newer note"
        store.userProfile.bio = "Newer bio"
        store.merge(backup)
        store.merge(backup)
        XCTAssertEqual(store.myGames.map(\.notes), ["Newer note"])
        XCTAssertEqual(store.userProfile.bio, "Newer bio")
        XCTAssertEqual(store.playSessions.count, 1)
    }

    func testTheSameContentPacksToTheSameText() throws {
        let store = filledStore()
        XCTAssertEqual(try BackupContent(store: store).packed(), try BackupContent(store: store).packed())
        XCTAssertThrowsError(try BackupContent(packed: "not a backup"))
    }

    func testLongIdListsAreAskedInBatchesTheServerAccepts() {
        let ids = (0..<120).map { _ in UUID().serverId }
        let batches = Backend.batches(ids)
        XCTAssertEqual(batches.flatMap { $0 }, ids)
        XCTAssertTrue(batches.allSatisfy { Backend.any("steam_id", in: $0).count < 3500 })
        XCTAssertTrue(Backend.batches([]).isEmpty)
    }
}
