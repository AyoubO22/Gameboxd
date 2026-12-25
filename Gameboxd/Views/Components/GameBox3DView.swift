//
//  GameBox3DView.swift
//  Gameboxd
//
//  The game's case in real 3D (RealityKit), built like the retail case: a moulded plastic shell in
//  the platform's colour, and the printed insert wrapped round it, the back with screenshots, the
//  blurb, the PEGI label and a barcode, the spine as on the shelf, the cover on the front. Lit as in
//  a photo studio, so the film catches the softboxes as it turns. Drag to turn it; let go and it
//  keeps its momentum, then settles on the front or the back. Tap to open it (CaseInterior.swift), and
//  flick the disc to spin it. Tilting the phone leans it a little.
//

import SwiftUI
import RealityKit

struct GameBox3DView: View {
    let game: Game
    var height: CGFloat = 360

    @State private var spin = SpinState()
    @State private var settleCount = 0
    @State private var leaning = false
    @State private var isOpen = false
    @State private var size = CGSize.zero
    /// Resets when the drag ends or is cancelled (the scroll view takes the touch, the page closes):
    /// either way the box is let go, so it never stays stuck mid-turn.
    @GestureState private var dragging = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        // Read (and so observed) only while the phone's tilt is followed.
        let tilt = leaning ? SIMD2(TiltMotion.shared.x, TiltMotion.shared.y) : .zero
        RealityView { content in
            content.camera = .virtual

            // A long lens from further back, as product shots are taken: little perspective.
            let camera = PerspectiveCamera()
            camera.camera.fieldOfViewInDegrees = SpinState.fieldOfView
            camera.position = [0, 0, SpinState.closedDistance]
            content.add(camera)
            spin.camera = camera

            let pivot = Entity()
            pivot.orientation = SpinState.orientation(yaw: spin.yaw, pitch: spin.pitch)
            content.add(pivot)
            spin.pivot = pivot

            for light in GameBoxFactory.studioLights() {
                content.add(light)
            }
            let studio = await GameBoxFactory.studio()
            if let studio {
                content.add(studio)
            }

            if let model = await GameBoxFactory.makeCase(for: game, studio: studio) {
                pivot.addChild(model.root)
                spin.model = model
                #if DEBUG
                // Launch argument `-box3DOpen 1`: start open, for simulator screenshots.
                if UserDefaults.standard.bool(forKey: "box3DOpen") { toggleOpen() }
                #endif
                // The closed case shows right away; the pictures inside come from the network.
                Task { await GameBoxFactory.loadInterior(for: game, into: model) }
            }

            spin.subscription = content.subscribe(to: SceneEvents.Update.self) { event in
                MainActor.assumeIsolated {
                    if spin.step(Float(event.deltaTime)) {
                        settleCount += 1
                    }
                }
            }
        }
        .frame(height: height)
        .onGeometryChange(for: CGSize.self) { $0.size } action: {
            size = $0
            spin.viewSize = $0
        }
        .contentShape(Rectangle())
        .gesture(
            DragGesture(minimumDistance: 2)
                .updating($dragging) { _, state, _ in state = true }
                .onChanged { value in
                    // Open, the disc sits on the right half: a drag starting there turns it.
                    if spin.isSpinningDisc || (!spin.isDragging && spin.showsDisc && value.startLocation.x > size.width / 2) {
                        spin.spinDisc(from: value.startLocation, to: value.location)
                    } else {
                        spin.drag(by: value.translation)
                    }
                }
        )
        .onChange(of: dragging) { _, now in
            if !now { spin.release() }
        }
        .onTapGesture { toggleOpen() }
        .sensoryFeedback(.impact(weight: .light, intensity: 0.8), trigger: settleCount)
        .onChange(of: tilt) { _, tilt in spin.lean(toward: tilt) }
        .onAppear {
            guard !reduceMotion, !leaning else { return }
            TiltMotion.shared.start()
            leaning = true
        }
        .onDisappear {
            if leaning {
                TiltMotion.shared.stop()
                leaning = false
            }
        }
        .accessibilityElement()
        .accessibilityLabel("Boîte de \(game.title)")
        .accessibilityValue(isOpen ? Text("Ouverte") : Text("Fermée"))
        .accessibilityHint("Touche la boîte pour l'ouvrir ou la fermer, fais glisser pour la tourner.")
        .accessibilityAddTraits(.isButton)
        .accessibilityAction { toggleOpen() }
    }

    private func toggleOpen() {
        guard spin.model != nil else { return }
        isOpen.toggle()
        spin.setOpen(isOpen, animated: !reduceMotion)
    }
}

// MARK: - Rotation and hinge physics

/// Drag sets the angles directly; on release a spring pulls the box to the
/// nearest face (front or back), carrying the finger's velocity as momentum.
/// A second spring swings the case open and shut.
@MainActor
final class SpinState {
    static let restYaw: Float = 0.42    // turned so the spine (left edge) faces you
    /// Open, turned just enough for the spread to read as an object rather than a flat picture.
    static let openYaw: Float = -0.12
    static let restPitch: Float = 0.07
    static let fieldOfView: Float = 24
    static let closedDistance: Float = 0.56

    var yaw: Float
    var pitch: Float = restPitch
    private var yawVelocity: Float = 0
    private var pitchVelocity: Float = 0
    private var targetYaw: Float
    /// The phone's tilt, as a small turn of the case: the studio's light slides over its film, as
    /// it would over a case held in the hand.
    private var lean = SIMD2<Float>(0, 0)
    private(set) var isDragging = false
    /// Let go after a drag, or opened or shut: the settle that follows gets a tap of haptics; a
    /// lean's doesn't.
    private var flung = false
    private var dragStart: (yaw: Float, pitch: Float)?
    private var lastDragYaw: Float = 0
    private var lastDragTime = Date()
    private var isSettled = true

    /// 0 shut, 1 open.
    private(set) var openness: Float = 0
    private var openVelocity: Float = 0
    private(set) var isOpen = false

    /// The disc's own turn: it follows the finger, then coasts on its hub.
    private(set) var discAngle: Float = 0
    private var discVelocity: Float = 0
    private(set) var isSpinningDisc = false
    private var lastDiscFinger: Float = 0
    private var lastDiscTime = Date()

    weak var pivot: Entity?
    weak var camera: Entity?
    var model: OpeningCase?
    var subscription: EventSubscription?
    var viewSize = CGSize.zero {
        didSet { placeCamera() }
    }

    init() {
        var rest = Self.restYaw
        #if DEBUG
        // Launch argument `-box3DYaw <radians>`: start rotated, for simulator screenshots.
        if let debugYaw = UserDefaults.standard.object(forKey: "box3DYaw") as? String, let value = Float(debugYaw) {
            rest = value
        }
        #endif
        yaw = rest
        targetYaw = rest
    }

    static func orientation(yaw: Float, pitch: Float) -> simd_quatf {
        simd_quatf(angle: pitch, axis: [1, 0, 0]) * simd_quatf(angle: yaw, axis: [0, 1, 0])
    }

    private var faceYaw: Float { isOpen ? Self.openYaw : Self.restYaw }

    // MARK: Opening

    /// Opens the case, turning its front to you first if need be, or shuts it.
    func setOpen(_ open: Bool, animated: Bool) {
        guard open != isOpen else { return }
        isOpen = open
        let turns = ((yaw - faceYaw) / (2 * .pi)).rounded()
        targetYaw = faceYaw + turns * 2 * .pi
        if !open { discVelocity = 0 }
        if !animated {
            openness = open ? 1 : 0
            openVelocity = 0
            yaw = targetYaw + lean.x
            yawVelocity = 0
            model?.apply(openness: openness)
            pivot?.orientation = Self.orientation(yaw: yaw, pitch: pitch)
            placeCamera()
        }
        flung = true
        isSettled = false
    }

    /// Steps back as the case opens, so the whole spread fits across the view.
    private func placeCamera() {
        guard let camera else { return }
        var open = Self.closedDistance
        if let model, viewSize.width > 0, viewSize.height > 0 {
            let across = 2 * tan(Self.fieldOfView / 2 * .pi / 180) * Float(viewSize.width / viewSize.height)
            open = max(open, model.spread * 1.14 / across)
        }
        camera.position.z = Self.closedDistance + (open - Self.closedDistance) * openness
    }

    // MARK: Disc

    /// The disc is in view: the case is open, there's one in it (not a game card), and its inside faces you.
    var showsDisc: Bool { isOpen && model?.disc != nil && cos(yaw) > 0 }

    /// Turns the disc with the finger, round the disc's centre on screen.
    func spinDisc(from start: CGPoint, to point: CGPoint) {
        guard let model, let camera, let disc = model.disc else { return }
        // Where the hub is on screen, near enough: its place in the scene, seen from the camera.
        let hub = disc.position(relativeTo: nil)
        let reach = camera.position.z - hub.z
        let scale = Float(viewSize.height) / (2 * tan(Self.fieldOfView / 2 * .pi / 180) * reach)
        let centre = SIMD2(Float(viewSize.width) / 2 + hub.x * scale, Float(viewSize.height) / 2 - hub.y * scale)
        func angle(_ p: CGPoint) -> Float { atan2(centre.y - Float(p.y), Float(p.x) - centre.x) }

        if !isSpinningDisc {
            isSpinningDisc = true
            isSettled = false
            discVelocity = 0
            lastDiscFinger = angle(start)
            lastDiscTime = Date()
        }
        let finger = angle(point)
        let turn = remainder(finger - lastDiscFinger, 2 * .pi) // the short way round
        lastDiscFinger = finger
        discAngle += turn
        let now = Date()
        let dt = Float(now.timeIntervalSince(lastDiscTime))
        if dt > 0.004 {
            discVelocity = turn / dt
            lastDiscTime = now
        }
        model.turnDisc(to: discAngle)
    }

    // MARK: Turning

    func drag(by translation: CGSize) {
        if dragStart == nil {
            dragStart = (yaw, pitch)
            lastDragYaw = yaw
            lastDragTime = Date()
            yawVelocity = 0     // a drag catching a settle starts from still
            pitchVelocity = 0
        }
        guard let start = dragStart else { return }
        isDragging = true
        isSettled = false
        yaw = start.yaw + Float(translation.width) * 0.012
        pitch = min(max(start.pitch + Float(translation.height) * 0.006, -0.5), 0.5)

        let now = Date()
        let dt = Float(now.timeIntervalSince(lastDragTime))
        if dt > 0.004 {
            yawVelocity = (yaw - lastDragYaw) / dt
            lastDragYaw = yaw
            lastDragTime = now
        }
        pivot?.orientation = Self.orientation(yaw: yaw, pitch: pitch)
    }

    func release() {
        if isSpinningDisc {
            isSpinningDisc = false
            // A finger held still before lifting throws nothing.
            let held = Date().timeIntervalSince(lastDiscTime) > 0.08
            discVelocity = held ? 0 : min(max(discVelocity, -30), 30)
        }
        guard isDragging else { return }
        isDragging = false
        dragStart = nil
        flung = true
        // A finger held still before lifting throws nothing.
        if Date().timeIntervalSince(lastDragTime) > 0.08 { yawVelocity = 0 }
        // Project where the flick would carry the box, then snap to the nearest face.
        let projected = yaw - lean.x + yawVelocity * 0.22
        let face = ((projected - faceYaw) / .pi).rounded()
        targetYaw = faceYaw + face * .pi
    }

    /// Follows the phone's tilt (-1…1 each way): up to about 7° of turn and 3° of nod.
    func lean(toward tilt: SIMD2<Double>) {
        let next = SIMD2<Float>(Float(tilt.x) * 0.12, Float(tilt.y) * 0.05)
        // A hand's tremor is ignored: each change restarts the spring, and the scene redraws
        // every frame while it runs.
        guard abs(next.x - lean.x) > 0.006 || abs(next.y - lean.y) > 0.004 else { return }
        lean = next
        if !isDragging { isSettled = false }
    }

    /// Advances one frame. Returns true on the frame the box comes to rest after a fling.
    func step(_ dt: Float) -> Bool {
        // At rest nothing moves, so nothing is touched: the scene stops re-rendering
        // (a perpetual idle animation kept the page at ~40 % CPU).
        guard let pivot, !isSettled else { return false }
        let dt = min(dt, 1.0 / 30.0)
        swing(dt)
        coast(dt)
        guard !isDragging else { return false }
        let goalYaw = targetYaw + lean.x
        let goalPitch = Self.restPitch + lean.y

        // Slightly under-damped spring: settles with a small, physical overshoot.
        let stiffness: Float = 55
        let damping: Float = 2 * stiffness.squareRoot() * 0.72
        yawVelocity += (stiffness * (goalYaw - yaw) - damping * yawVelocity) * dt
        yaw += yawVelocity * dt
        pitchVelocity += (stiffness * (goalPitch - pitch) - damping * pitchVelocity) * dt
        pitch += pitchVelocity * dt

        pivot.orientation = Self.orientation(yaw: yaw, pitch: pitch)

        let resting = abs(goalYaw - yaw) < 0.004 && abs(yawVelocity) < 0.02
            && abs(goalPitch - pitch) < 0.004 && abs(pitchVelocity) < 0.02
            && openness == (isOpen ? 1 : 0) && discVelocity == 0 && !isSpinningDisc
        guard resting else { return false }
        isSettled = true
        defer { flung = false }
        return flung
    }

    /// The hinges: a softer spring that stops dead at either end, plastic against plastic.
    private func swing(_ dt: Float) {
        let goal: Float = isOpen ? 1 : 0
        guard openness != goal else { return }
        let stiffness: Float = 38
        openVelocity += (stiffness * (goal - openness) - 2 * stiffness.squareRoot() * 0.9 * openVelocity) * dt
        openness = min(max(openness + openVelocity * dt, 0), 1)
        if abs(goal - openness) < 0.002 {
            openness = goal
            openVelocity = 0
        }
        model?.apply(openness: openness)
        placeCamera()
    }

    /// The disc runs down on friction, for a few seconds.
    private func coast(_ dt: Float) {
        guard !isSpinningDisc, discVelocity != 0 else { return }
        discVelocity *= exp(-0.9 * dt)
        if abs(discVelocity) < 0.05 { discVelocity = 0 }
        discAngle += discVelocity * dt
        model?.turnDisc(to: discAngle)
    }
}

// MARK: - Case construction

@MainActor
enum GameBoxFactory {
    /// The insert is laid out at 2 points per millimetre and rendered at 4×: 8 pixels a millimetre.
    private static let printScale: CGFloat = 2

    /// Direct light on top of the studio's reflections: a key from the upper left, which gives the
    /// faces their shading, and a rim from behind that outlines the edges.
    static func studioLights() -> [Entity] {
        let key = DirectionalLight()
        key.light.intensity = 1800
        key.look(at: .zero, from: [-0.35, 0.45, 0.6], relativeTo: nil)

        let fill = DirectionalLight()
        fill.light.intensity = 350
        fill.look(at: .zero, from: [0.5, 0.05, 0.4], relativeTo: nil)

        let rim = DirectionalLight()
        rim.light.intensity = 1100
        rim.look(at: .zero, from: [0.2, 0.3, -0.6], relativeTo: nil)
        return [key, fill, rim]
    }

    /// The photographer's studio the film and plastic reflect (image-based light); nil if it
    /// can't be built, and the direct lights carry on alone.
    static func studio() async -> Entity? {
        guard let backdrop = render(StudioBackdrop(), scale: 1) else { return nil }
        do {
            let environment = try await EnvironmentResource(equirectangular: backdrop, withName: "studio")
            let studio = Entity()
            studio.components.set(ImageBasedLightComponent(source: .single(environment), intensityExponent: 0.4))
            return studio
        } catch {
            print("GameBox3D: no studio light: \(error)")
            return nil
        }
    }

    static func makeCase(for game: Game, studio: Entity?) async -> OpeningCase? {
        var artURL = game.artURL
        if game.boxArtURL == nil, let found = try? await IGDBService.shared.boxArtURL(title: game.title, year: game.releaseYear) {
            artURL = found // a Discover/Search game: not in the library, so not looked up yet
        }
        let band = PlatformBand(platform: game.platform)
        var cover: UIImage?
        var art: SpineArt?
        if let artURL {
            cover = await ImageCache.shared.load(artURL)
            // The same cut as the shelf: the colour its spine is printed on, and whether the
            // cover is a box scan already carrying the header and the PEGI label.
            art = await ImageCache.shared.spineArt(for: artURL, kind: band.kind)
        }
        let tint = art?.ground ?? cover.flatMap { ImageCache.averageColor(of: $0)?.printed() } ?? UIColor(game.coverColor)
        var screenshots: [UIImage] = []
        for string in game.screenshotURLs.prefix(3) {
            if let url = URL(string: string), let image = await ImageCache.shared.load(url) {
                screenshots.append(image)
            }
        }

        let solid = CaseSolid(kind: band.kind)
        let sleeve = CaseSleeve(game: game, band: band, solid: solid, cover: cover, tint: tint,
                                scanned: (art?.banner ?? 0) > 0, screenshots: screenshots, mm: printScale)
        guard let sheet = render(sleeve, scale: 4),
              let seam = render(SeamStrip(), scale: 1),
              let shade = render(ContactShadow(solid: solid), scale: 1) else {
            return nil
        }

        do {
            let plastic = band.kind.plastic
            let wallMaterial = try await moulding(seam, plastic: plastic)
            let filmMaterial = try await film(over: sheet)
            let shellMaterial = shell(plastic)
            let model = OpeningCase(solid: solid, shadow: try await contactShadow(shade, solid: solid))
            for part in CaseMesh.Part.allCases {
                model.add(ModelEntity(mesh: try CaseMesh.walls(solid, part), materials: [wallMaterial]), to: part)
                model.add(ModelEntity(mesh: try CaseMesh.insert(solid, part), materials: [filmMaterial]), to: part)
                model.add(ModelEntity(mesh: try CaseMesh.inside(solid, part), materials: [shellMaterial]), to: part)
                if part != .spine {
                    model.add(ModelEntity(mesh: try CaseMesh.face(solid, part), materials: [shellMaterial]), to: part)
                }
            }
            // Stand-ins until `loadInterior` finds better. Never the cover on the disc: its logo would
            // sit under the printed title.
            try await furnish(model, game: game, band: band, tint: tint,
                              art: screenshots.first ?? cover, discArt: screenshots.dropFirst().first)
            model.light(with: studio)
            return model
        } catch {
            print("GameBox3D: failed to build the case: \(error)")
            return nil
        }
    }

    /// The insert under its clear film: printed card, with a glossy coat over it.
    static func film(over sheet: CGImage) async throws -> PhysicallyBasedMaterial {
        let texture = try await TextureResource(image: sheet, options: .init(semantic: .color))
        var material = PhysicallyBasedMaterial()
        material.baseColor = .init(texture: .init(texture))
        material.roughness = 0.55
        material.metallic = 0.0
        material.clearcoat = 1.0
        material.clearcoatRoughness = 0.04
        material.faceCulling = .none
        return material
    }

    /// The faces' plastic, seen through the film above and below the insert and along the rim.
    private static func shell(_ plastic: CasePlastic) -> PhysicallyBasedMaterial {
        var material = PhysicallyBasedMaterial()
        material.baseColor = .init(tint: UIColor(plastic.base))
        material.roughness = 0.35
        material.metallic = 0.0
        material.clearcoat = 1.0
        material.clearcoatRoughness = 0.05
        material.faceCulling = .none
        return material
    }

    /// The walls: satin moulded plastic, with the groove where the two halves close.
    private static func moulding(_ seam: CGImage, plastic: CasePlastic) async throws -> PhysicallyBasedMaterial {
        let texture = try await TextureResource(image: seam, options: .init(semantic: .color))
        var material = PhysicallyBasedMaterial()
        material.baseColor = .init(tint: UIColor(plastic.base), texture: .init(texture))
        material.roughness = 0.42
        material.metallic = 0.0
        material.clearcoat = 0.4
        material.clearcoatRoughness = 0.2
        material.faceCulling = .none
        return material
    }

    /// A soft shadow on the surface the case stands on, turning with it.
    private static func contactShadow(_ image: CGImage, solid: CaseSolid) async throws -> ModelEntity {
        let texture = try await TextureResource(image: image, options: .init(semantic: .color))
        var material = UnlitMaterial()
        material.color = .init(tint: .white, texture: .init(texture))
        material.blending = .transparent(opacity: 0.75)
        let reach = ContactShadow.spread * 2
        let plane = ModelEntity(mesh: .generatePlane(width: Float(solid.width + reach) / 1000, depth: Float(solid.depth + reach) / 1000),
                                materials: [material])
        plane.position.y = -Float(solid.height) / 2000 - 0.0004
        return plane
    }

    static func render<V: View>(_ view: V, scale: CGFloat) -> CGImage? {
        let renderer = ImageRenderer(content: view)
        renderer.scale = scale
        return renderer.cgImage
    }
}

/// Across a wall, back to front: the plastic, and the groove where the two halves of the case
/// close (left half); plain plastic for the hinge, which is one piece (right half).
private struct SeamStrip: View {
    var body: some View {
        HStack(spacing: 0) {
            VStack(spacing: 0) {
                Color.white
                Color(white: 0.7).frame(height: 1)
                Color(white: 0.3).frame(height: 2)
                Color(white: 1).frame(height: 1)
                Color.white
            }
            Color.white
        }
        .frame(width: 8, height: 64)
    }
}

/// The shadow under the case, seen from above: dark where it stands, fading out round it.
private struct ContactShadow: View {
    let solid: CaseSolid
    /// How far it reaches past the case, in millimetres.
    static let spread: CGFloat = 16

    var body: some View {
        RoundedRectangle(cornerRadius: 3)
            .fill(Color.black)
            .frame(width: solid.width, height: solid.depth)
            .blur(radius: 5)
            .frame(width: solid.width + Self.spread * 2, height: solid.depth + Self.spread * 2)
    }
}

// MARK: - Platforms

/// The platform's retail case and the header its sleeve carries (European editions).
struct PlatformBand {
    /// Which retail case it is: its size, its plastic and how its sleeve is printed (CaseModel.swift).
    enum Kind: String {
        case ps5, ps4, xboxSeries, xboxOne, switch1, switch2, pc, mac, mobile
    }

    let kind: Kind
    let label: String
    /// The platform's colour: the header printed on the sleeve, and the platform chip.
    let color: Color
    /// Text printed on the band.
    let ink: Color

    /// Platforms offered on the game page. RAWG's list is often incomplete (a PS5 release
    /// added after launch is missing), so the choice is never limited to it.
    static let choices = ["PlayStation 5", "PlayStation 4", "Xbox Series X|S", "Xbox One",
                          "Nintendo Switch", "Nintendo Switch 2", "PC", "Mac", "iOS", "Android"]

    init(platform: String) {
        let p = platform.lowercased()
        if p.contains("playstation") || p.hasPrefix("ps") {
            if p.contains("4") {
                // PS4: blue band, white logo.
                kind = .ps4; label = "PS4"; color = Color(hex: "003791"); ink = .white
            } else {
                // PS5: white band, black logo; the case is the PS4's blue plastic.
                kind = .ps5; label = "PS5"; color = Color(hex: "F4F5F7"); ink = Color(hex: "0B0B0C")
            }
        } else if p.contains("xbox") {
            // Series X|S sleeves dropped the green band in 2021; the chip stays Xbox green.
            kind = p.contains("series") ? .xboxSeries : .xboxOne
            label = "XBOX"; color = Color(hex: "107C10"); ink = .white
        } else if p.contains("switch") || p.contains("nintendo") {
            // Switch 1 cases are clear plastic (the red is the printed spine); Switch 2 cases are red.
            let second = p.contains("switch 2") || p.contains("switch2")
            kind = second ? .switch2 : .switch1
            label = second ? "SWITCH 2" : "SWITCH"; color = Color(hex: "E60012"); ink = .white
        } else if p.contains("ios") || p.contains("android") || p.contains("mobile") {
            kind = .mobile; label = "MOBILE"; color = Color(hex: "5C6167"); ink = .white
        } else if p.contains("mac") {
            kind = .mac; label = "MAC"; color = Color(hex: "8E8E93"); ink = .white
        } else {
            kind = .pc; label = "PC"; color = Color(hex: "121212"); ink = .white
        }
    }
}

extension UIColor {
    /// Relative luminance above the midpoint: dark text reads better on it.
    var isLight: Bool {
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        getRed(&r, green: &g, blue: &b, alpha: &a)
        return 0.2126 * r + 0.7152 * g + 0.0722 * b > 0.6
    }

    /// WCAG relative luminance, from linearised channels: 0 for black, 1 for white.
    var relativeLuminance: CGFloat {
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        getRed(&r, green: &g, blue: &b, alpha: &a)
        func linear(_ c: CGFloat) -> CGFloat { c <= 0.04045 ? c / 12.92 : pow((c + 0.055) / 1.055, 2.4) }
        return 0.2126 * linear(r) + 0.7152 * linear(g) + 0.0722 * linear(b)
    }

    func darker(_ amount: CGFloat) -> UIColor {
        var h: CGFloat = 0, s: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        getHue(&h, saturation: &s, brightness: &b, alpha: &a)
        return UIColor(hue: h, saturation: s, brightness: max(b - amount, 0), alpha: a)
    }
}
