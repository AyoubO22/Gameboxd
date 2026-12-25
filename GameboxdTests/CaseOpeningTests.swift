import CoreGraphics
import RealityKit
import XCTest
@testable import Gameboxd

@MainActor
final class CaseOpeningTests: XCTestCase {
    private let kinds: [PlatformBand.Kind] = [.ps5, .ps4, .xboxSeries, .xboxOne, .switch1, .switch2, .pc, .mac, .mobile]

    /// Each part's walls, in the scene, added to a case of this kind.
    private func makeCase(_ kind: PlatformBand.Kind) throws -> (OpeningCase, [CaseMesh.Part: ModelEntity]) {
        let solid = CaseSolid(kind: kind)
        let model = OpeningCase(solid: solid, shadow: Entity())
        var parts: [CaseMesh.Part: ModelEntity] = [:]
        for part in CaseMesh.Part.allCases {
            let walls = ModelEntity(mesh: try CaseMesh.walls(solid, part), materials: [])
            model.add(walls, to: part)
            parts[part] = walls
        }
        return (model, parts)
    }

    func testShutThePartsMakeTheWholeCase() throws {
        for kind in kinds {
            let (model, parts) = try makeCase(kind)
            model.apply(openness: 0)
            let bounds = parts.values.map { $0.visualBounds(relativeTo: model.root) }.reduce(BoundingBox()) { $0.union($1) }
            let spec = kind.spec
            XCTAssertEqual(bounds.extents.x, Float(spec.width) / 1000, accuracy: 1e-5)
            XCTAssertEqual(bounds.extents.y, Float(spec.height) / 1000, accuracy: 1e-5)
            XCTAssertEqual(bounds.extents.z, Float(spec.spine) / 1000, accuracy: 1e-5)
            // The two halves meet on the seam.
            XCTAssertEqual(try XCTUnwrap(parts[.lid]).visualBounds(relativeTo: model.root).min.z, 0, accuracy: 1e-5)
            XCTAssertEqual(try XCTUnwrap(parts[.tray]).visualBounds(relativeTo: model.root).max.z, 0, accuracy: 1e-5)
        }
    }

    func testOpenTheLidLiesBesideTheTrayAndTheSpreadIsCentred() throws {
        for kind in kinds {
            let (model, parts) = try makeCase(kind)
            let scene = Entity()
            scene.addChild(model.root)
            model.apply(openness: 1)
            let lid = try XCTUnwrap(parts[.lid]).visualBounds(relativeTo: scene)
            let tray = try XCTUnwrap(parts[.tray]).visualBounds(relativeTo: scene)
            XCTAssertLessThan(lid.max.x, tray.min.x + 0.002)
            XCTAssertEqual(tray.max.x, model.spread / 2, accuracy: 0.002)
            XCTAssertEqual(lid.min.x, -model.spread / 2, accuracy: 0.008) // not quite flat
        }
    }

    func testTheCaseOpensThenShutsAndComesToRest() throws {
        let (model, _) = try makeCase(.ps5)
        let pivot = Entity(), camera = Entity()
        let spin = SpinState()
        spin.pivot = pivot
        spin.camera = camera
        spin.model = model
        spin.viewSize = CGSize(width: 400, height: 340)

        func settle() -> Bool { (0..<600).contains { _ in spin.step(1 / 60) } }
        spin.setOpen(true, animated: true)
        XCTAssertTrue(settle())
        XCTAssertEqual(spin.openness, 1)
        XCTAssertGreaterThan(camera.position.z, SpinState.closedDistance)
        spin.setOpen(false, animated: true)
        XCTAssertTrue(settle())
        XCTAssertEqual(spin.openness, 0)
        XCTAssertEqual(camera.position.z, SpinState.closedDistance, accuracy: 1e-5)
        XCTAssertFalse(spin.step(1 / 60), "at rest, nothing moves")
    }

    func testOpeningFromTheBackTurnsToTheFront() {
        let spin = SpinState()
        let pivot = Entity()
        spin.pivot = pivot
        spin.yaw = SpinState.restYaw + .pi
        spin.setOpen(true, animated: true)
        for _ in 0..<600 { _ = spin.step(1 / 60) }
        XCTAssertGreaterThan(cos(spin.yaw), 0.9)
    }

    func testReducedMotionOpensAtOnce() throws {
        let (model, _) = try makeCase(.switch1)
        let spin = SpinState()
        spin.model = model
        spin.setOpen(true, animated: false)
        XCTAssertEqual(spin.openness, 1)
        XCTAssertFalse(spin.showsDisc, "a Switch case holds a card")
    }

    func testTheInsidePictureIsCutToThePanel() throws {
        let context = try XCTUnwrap(CGContext(data: nil, width: 1600, height: 900, bitsPerComponent: 8, bytesPerRow: 0,
                                              space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue))
        let crop = try XCTUnwrap(InsideArtPicker.crop(try XCTUnwrap(context.makeImage()), aspect: 0.8))
        XCTAssertEqual(CGFloat(crop.width) / CGFloat(crop.height), 0.8, accuracy: 0.01)
        XCTAssertEqual(crop.height, 900)
    }

    /// Replacing the material of an entity on screen crashes RealityKit: a reprint keeps it, and
    /// changes the picture in its texture.
    func testReprintingKeepsTheTexture() async throws {
        func picture(_ side: Int) throws -> CGImage {
            let context = try XCTUnwrap(CGContext(data: nil, width: side, height: side, bitsPerComponent: 8, bytesPerRow: 0,
                                                  space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue))
            return try XCTUnwrap(context.makeImage())
        }
        let label = ModelEntity(mesh: .generatePlane(width: 0.1, height: 0.1))
        func texture() throws -> TextureResource {
            let material = try XCTUnwrap(label.model?.materials.first as? PhysicallyBasedMaterial)
            return try XCTUnwrap(material.baseColor.texture?.resource)
        }
        try await GameBoxFactory.reprint(try picture(16), on: label)
        let first = try texture()
        try await GameBoxFactory.reprint(try picture(32), on: label)
        XCTAssertEqual(first.width, 32, "the first texture carries the new picture")
        XCTAssertEqual(try texture().width, 32)
    }
}
