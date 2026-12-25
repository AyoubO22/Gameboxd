//
//  CaseInterior.swift
//  Gameboxd
//
//  The game page's case, open: the tray with its disc (or its game card, on Switch) on the right,
//  an illustration printed inside the lid on the left, and the two hinges between them, either side
//  of the spine, that let a real case lie flat.
//

import RealityKit
import SwiftUI

/// The case put together: a tray that stays put, a spine hinged on it, a lid hinged on the spine.
@MainActor
final class OpeningCase {
    let root = Entity()
    let solid: CaseSolid
    private let tray = Entity()
    private let spine = Entity()
    private let lid = Entity()
    private let shadow: Entity
    /// The illustration inside the lid.
    private(set) var art: ModelEntity?
    /// Turns about its own axis; nil in a Switch case, which holds a card.
    private(set) var disc: ModelEntity?
    /// Where the disc's or the card's print goes.
    private(set) var label: ModelEntity?

    /// Open, the lid stops short of flat: it stands up a little and catches the light.
    private static let lidRest: Float = 0.2

    init(solid: CaseSolid, shadow: Entity) {
        self.solid = solid
        self.shadow = shadow
        spine.position = [solid.hingeX, 0, -solid.hingeDepth]
        lid.position = [0, 0, solid.hingeDepth * 2]
        root.addChild(tray)
        root.addChild(spine)
        spine.addChild(lid)
        root.addChild(shadow)
    }

    /// Adds an entity built round the closed case's centre to the part it moves with.
    func add(_ entity: Entity, to part: CaseMesh.Part) {
        switch part {
        case .tray: tray.addChild(entity)
        case .spine:
            entity.position -= [solid.hingeX, 0, -solid.hingeDepth]
            spine.addChild(entity)
        case .lid:
            entity.position -= [solid.hingeX, 0, solid.hingeDepth]
            lid.addChild(entity)
        }
    }

    func furnish(art: ModelEntity, label: ModelEntity, disc: ModelEntity?) {
        self.art = art
        self.label = label
        self.disc = disc
    }

    /// The studio's reflections, on everything but the shadow.
    func light(with studio: Entity?) {
        guard let studio else { return }
        func visit(_ entity: Entity) {
            if entity is ModelEntity { entity.components.set(ImageBasedLightReceiverComponent(imageBasedLight: studio)) }
            entity.children.forEach(visit)
        }
        visit(tray)
        visit(spine)
    }

    /// How far the open case reaches past the tray's hinge side, and its whole width, in metres.
    private var reach: Float { Float(solid.width) / 1000 / 2 + solid.hingeDepth }
    var spread: Float { Float(solid.width) / 1000 + reach * 2 }

    /// 0 shut, 1 open. Each hinge takes half the turn; the case slides so the spread stays centred.
    func apply(openness: Float) {
        spine.orientation = simd_quatf(angle: -.pi / 2 * openness, axis: [0, 1, 0])
        lid.orientation = simd_quatf(angle: (-.pi / 2 + Self.lidRest) * openness, axis: [0, 1, 0])
        root.position.x = reach * openness
        // One shadow, stretched as far as the lid reaches past the tray: nothing until it's upright.
        let width = Float(solid.width) / 1000
        let past = max(0, -cos((.pi - Self.lidRest) * openness)) * width + solid.hingeDepth * 2 * openness
        shadow.position.x = -past / 2
        shadow.scale.x = 1 + past / width
    }

    func turnDisc(to angle: Float) {
        disc?.orientation = simd_quatf(angle: angle, axis: [0, 0, 1])
    }
}

// MARK: - What's inside

extension GameBoxFactory {
    /// The illustration's panel inside the lid, in millimetres.
    static func artSize(_ solid: CaseSolid) -> CGSize {
        CGSize(width: solid.panel - 3, height: solid.insertHeight - 2)
    }

    static func furnish(_ model: OpeningCase, game: Game, band: PlatformBand, tint: UIColor,
                        art: UIImage?, discArt: UIImage?) async throws {
        let solid = model.solid
        let half = Float(solid.depth / 2 - solid.edge) / 1000 // the panels' inner sides
        let size = artSize(solid)

        let page = ModelEntity(mesh: .generatePlane(width: Float(size.width) / 1000, height: Float(size.height) / 1000))
        page.orientation = simd_quatf(angle: .pi, axis: [0, 1, 0]) // faces into the case
        page.position = [Float(solid.edge - solid.rim) / 2000, 0, half - 0.0003]
        model.add(page, to: .lid)

        let floor = CGSize(width: solid.width - solid.edge * 2, height: solid.height - solid.edge * 2)
        if let moulding = render(TrayMoulding(size: floor, plastic: band.kind.plastic, holdsCard: band.kind.isSwitch), scale: 6) {
            let tray = ModelEntity(mesh: .generatePlane(width: Float(floor.width) / 1000, height: Float(floor.height) / 1000,
                                                        cornerRadius: Float(max(solid.corner - solid.edge, 0)) / 1000),
                                   materials: [try await film(over: moulding)])
            tray.position.z = -half + 0.0002
            model.add(tray, to: .tray)
        }

        if band.kind.isSwitch {
            let body = GameCardPrint.size
            let card = ModelEntity(mesh: .generateBox(width: Float(body.width) / 1000, height: Float(body.height) / 1000, depth: 0.003, cornerRadius: 0.001),
                                   materials: [SimpleMaterial(color: UIColor(white: 0.12, alpha: 1), roughness: 0.5, isMetallic: false)])
            card.position = [Float(TrayMoulding.cardCentre.x) / 1000, Float(TrayMoulding.cardCentre.y) / 1000, -half + 0.0017]
            let label = ModelEntity(mesh: .generatePlane(width: Float(body.width - 2) / 1000, height: Float(body.height - 2) / 1000, cornerRadius: 0.0008))
            label.position.z = 0.0016
            card.addChild(label)
            model.add(card, to: .tray)
            model.furnish(art: page, label: label, disc: nil)
        } else {
            var hubMaterial = PhysicallyBasedMaterial()
            hubMaterial.baseColor = .init(tint: UIColor(band.kind.plastic.lit))
            hubMaterial.roughness = 0.4
            let hub = ModelEntity(mesh: .generateCylinder(height: 0.004, radius: Float(DiscPrint.hole) / 1000 - 0.0004), materials: [hubMaterial])
            hub.orientation = simd_quatf(angle: .pi / 2, axis: [1, 0, 0])
            hub.position.z = -half + 0.002
            model.add(hub, to: .tray)
            let disc = ModelEntity(mesh: try CaseMesh.disc(radius: Float(DiscPrint.radius) / 1000, hole: Float(DiscPrint.hole) / 1000))
            disc.position.z = -half + 0.0028
            model.add(disc, to: .tray)
            model.furnish(art: page, label: disc, disc: disc)
        }
        try await print(in: model, game: game, band: band, tint: tint, art: art, discArt: discArt)
    }

    /// Prints the lid's illustration and the disc's (or the card's) label.
    private static func print(in model: OpeningCase, game: Game, band: PlatformBand, tint: UIColor,
                              art: UIImage?, discArt: UIImage?) async throws {
        if let page = render(ArtFill(art: art, ground: Color(tint), size: artSize(model.solid)), scale: 6) {
            try await reprint(page, on: model.art)
        }
        if model.disc != nil {
            guard let print = render(DiscPrint(art: discArt, ground: Color(tint), title: game.title, band: band), scale: 8) else { return }
            try await reprint(print, on: model.label, metallic: 0.25)
        } else if let print = render(GameCardPrint(art: discArt, ground: Color(tint), title: game.title, band: band), scale: 24) {
            try await reprint(print, on: model.label)
        }
    }

    /// Reprinting changes the picture in the texture, never the material: RealityKit crashes when
    /// the materials of an entity already on screen are replaced (CoreRE, processDirtyComponents).
    static func reprint(_ image: CGImage, on entity: ModelEntity?, metallic: Float = 0) async throws {
        if let printed = entity?.model?.materials.first as? PhysicallyBasedMaterial, let texture = printed.baseColor.texture?.resource {
            try await texture.replace(using: image, options: .init(semantic: .color))
        } else {
            var material = try await film(over: image)
            material.metallic = .init(floatLiteral: metallic)
            entity?.model?.materials = [material]
        }
    }

    /// The pictures already picked, so coming back to a page doesn't fetch and compare them again.
    private static var picked: [UUID: [UIImage]] = [:]

    /// Swaps in the best pictures once they're found: Steam's key art, IGDB's artworks and
    /// everyone's screenshots, ranked by `InsideArtPicker` (a character, no logo, cropped round
    /// them). The stand-ins stay when nothing is usable.
    static func loadInterior(for game: Game, into model: OpeningCase) async {
        let picks: [UIImage]
        if let known = picked[game.id] {
            picks = known
        } else {
            let size = artSize(model.solid)
            let candidates = await artCandidates(for: game)
            picks = await Task.detached(priority: .utility) {
                InsideArtPicker.ranked(from: candidates, count: 2, aspect: size.width / size.height)
            }.value.map { UIImage(cgImage: $0) }
            // ponytail: forgets everything at 20 games, an LRU if people browse more than that
            if picked.count >= 20 { picked.removeAll() }
            if !picks.isEmpty { picked[game.id] = picks }
        }
        guard let first = picks.first else { return }
        do {
            try await print(in: model, game: game, band: PlatformBand(platform: game.platform), tint: UIColor(game.coverColor),
                            art: first, discArt: picks.dropFirst().first ?? first)
        } catch {
            Swift.print("GameBox3D: failed to print the inside: \(error)")
        }
    }

    private static func artCandidates(for game: Game) async -> [InsideArtPicker.Candidate] {
        var official: [URL] = [], shots: [URL] = []
        if let appId = await StickerService.shared.steamAppId(for: game) {
            official += [SteamStore.heroURL(appId: appId)].compactMap { $0 }
            shots += await SteamStore.screenshots(appId: appId, limit: 3)
        }
        if let art = try? await IGDBService.shared.stickerArt(title: game.title, year: game.releaseYear) {
            official += art.artworks.prefix(3)
            shots += art.screenshots.prefix(3)
        }
        shots += game.screenshotURLs.prefix(2).compactMap(URL.init(string:))
        let sources = official.map { (url: $0, isArtwork: true) } + shots.prefix(4).map { (url: $0, isArtwork: false) }

        // The files themselves, not ImageCache's downsized images: a wide banner needs its full height.
        return await withTaskGroup(of: (Int, InsideArtPicker.Candidate)?.self) { group in
            for (index, source) in sources.enumerated() {
                group.addTask {
                    guard let (data, response) = try? await URLSession.shared.data(from: source.url),
                          (response as? HTTPURLResponse)?.statusCode == 200 else { return nil }
                    return (index, InsideArtPicker.Candidate(data: data, isArtwork: source.isArtwork))
                }
            }
            var found: [(Int, InsideArtPicker.Candidate)] = []
            for await candidate in group { if let candidate { found.append(candidate) } }
            return found.sorted { $0.0 < $1.0 }.map(\.1)
        }
    }
}

// MARK: - Prints (1 point per millimetre)

/// A picture filling a panel, or the game's colour without one.
private struct ArtFill: View {
    let art: UIImage?
    let ground: Color
    let size: CGSize

    var body: some View {
        Group {
            if let art {
                Image(uiImage: art).resizable().scaledToFill()
            } else {
                ground
            }
        }
        .frame(width: size.width, height: size.height)
        .clipped()
    }
}

/// The tray's floor: the well the disc sits in, or the slot for the card.
private struct TrayMoulding: View {
    let size: CGSize
    let plastic: CasePlastic
    let holdsCard: Bool
    /// The card's place, from the middle of the tray (up is positive).
    static let cardCentre = CGPoint(x: 0, y: 42)

    var body: some View {
        ZStack {
            plastic.base
            if holdsCard {
                RoundedRectangle(cornerRadius: 2)
                    .fill(plastic.shade)
                    .strokeBorder(plastic.lit, lineWidth: 0.5)
                    .frame(width: GameCardPrint.size.width + 4, height: GameCardPrint.size.height + 4)
                    .offset(x: Self.cardCentre.x, y: -Self.cardCentre.y)
            } else {
                Circle()
                    .fill(plastic.shade)
                    .strokeBorder(plastic.lit, lineWidth: 0.5)
                    .frame(width: DiscPrint.radius * 2 + 4, height: DiscPrint.radius * 2 + 4)
            }
        }
        .frame(width: size.width, height: size.height)
    }
}

/// The disc's printed side, 12 cm across; `CaseMesh.disc` cuts the circle and the hole.
private struct DiscPrint: View {
    let art: UIImage?
    let ground: Color
    let title: String
    let band: PlatformBand
    static let radius: CGFloat = 60
    static let hole: CGFloat = 7.5

    var body: some View {
        let size = Self.radius * 2
        ArtFill(art: art, ground: ground, size: CGSize(width: size, height: size))
            .overlay { LinearGradient(colors: [.clear, .black.opacity(0.55)], startPoint: .center, endPoint: .bottom) }
            // The clear ring round the hole, and the moulded one inside it.
            .overlay { Circle().fill(Color(white: 0.78)).frame(width: 36, height: 36) }
            .overlay { Circle().strokeBorder(Color(white: 0.6), lineWidth: 0.5).frame(width: 26, height: 26) }
            .overlay(alignment: .bottom) {
                VStack(spacing: 2) {
                    PrintedTitle(title: title, size: 6.5).frame(width: 66, height: 15)
                    PrintedChip(band: band, size: 3.6)
                }
                .padding(.bottom, 8)
            }
            .overlay { Circle().strokeBorder(Color(white: 0.85), lineWidth: 0.8) }
    }
}

/// A Switch game card's label.
private struct GameCardPrint: View {
    let art: UIImage?
    let ground: Color
    let title: String
    let band: PlatformBand
    static let size = CGSize(width: 21, height: 31)

    var body: some View {
        ArtFill(art: art, ground: ground, size: CGSize(width: Self.size.width - 2, height: Self.size.height - 2))
            .overlay { LinearGradient(colors: [.clear, .black.opacity(0.6)], startPoint: .center, endPoint: .bottom) }
            .overlay(alignment: .top) { PrintedChip(band: band, size: 1.5).padding(.top, 1.2) }
            .overlay(alignment: .bottom) { PrintedTitle(title: title, size: 2.4).padding(1.2) }
    }
}

private struct PrintedTitle: View {
    let title: String
    let size: CGFloat

    var body: some View {
        Text(verbatim: title.uppercased())
            .font(.system(size: size, weight: .black).width(.condensed))
            .foregroundStyle(.white)
            .multilineTextAlignment(.center)
            .lineLimit(2)
            .minimumScaleFactor(0.5)
    }
}

private struct PrintedChip: View {
    let band: PlatformBand
    let size: CGFloat

    var body: some View {
        Text(verbatim: band.label)
            .font(.system(size: size, weight: .heavy))
            .foregroundStyle(band.ink)
            .padding(.horizontal, size * 0.7)
            .padding(.vertical, size * 0.2)
            .background(band.color, in: Capsule())
    }
}
