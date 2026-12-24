import XCTest
@testable import Gameboxd

@MainActor
final class ReactionsTests: XCTestCase {
    private func activity(_ extra: String) throws -> RemoteActivity {
        let json = #"{"created_at":"2026-11-09 21:02:10.170Z","game_title":"Hades","id":"\#(UUID().uuidString)","kind":"played","user_id":"9bba121d-ae84-40e1-a91c-51cf703717e9"\#(extra)}"#
        return try Backend.decoder.decode(RemoteActivity.self, from: Data(json.utf8))
    }

    func testCountsComeWithTheActivity() throws {
        let shared = try activity(#","likes":3,"liked":true,"comments":2"#)
        SocialService.shared.remember([shared])
        XCTAssertEqual(SocialService.shared.reactions[shared.id], Reactions(likes: 3, liked: true, comments: 2))
    }

    func testAnOlderServerWithoutCountsShowsNoButtons() throws {
        let shared = try activity("")
        SocialService.shared.remember([shared])
        XCTAssertNil(SocialService.shared.reactions[shared.id])
    }

    func testLikingTwiceGoesBack() {
        var reactions = Reactions(likes: 0, liked: false, comments: 0)
        reactions.toggleLike()
        XCTAssertEqual(reactions, Reactions(likes: 1, liked: true, comments: 0))
        reactions.toggleLike()
        XCTAssertEqual(reactions, Reactions(likes: 0, liked: false, comments: 0))
    }

    func testWhatCanBeSent() {
        XCTAssertEqual(RemoteComment.sendable("  Bravo !\n"), "Bravo !")
        XCTAssertNil(RemoteComment.sendable(" \n "))
        XCTAssertNotNil(RemoteComment.sendable(String(repeating: "a", count: 500)))
        XCTAssertNil(RemoteComment.sendable(String(repeating: "a", count: 501)))
    }

    #if DEBUG
    func testDemoFeedDecodes() {
        XCTAssertEqual(DemoShelf.feed.count, 3)
        XCTAssertEqual(DemoShelf.comments.count, 3)
    }
    #endif
}
