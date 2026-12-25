//
//  CaseMesh.swift
//  Gameboxd
//
//  The game page's case as a solid: a moulded plastic shell with rounded edges, and the printed
//  insert wrapped round it from the back, over the spine, to the front, as on a real retail case.
//  Built round its centre, in metres: the front faces +z, the spine -x. It comes in three parts, the
//  tray (back), the spine and the lid (front), which close along the seam and open on two hinges.
//

import RealityKit
import UIKit

/// A retail case's shape, in millimetres, as the 3D box builds it.
struct CaseSolid {
    let width: CGFloat
    let height: CGFloat
    /// Thickness: the spine.
    let depth: CGFloat
    /// Radius of the corners seen from the front. Kept inside the caps, so the insert wraps
    /// round a straight hinge.
    let corner: CGFloat
    /// Radius where the faces roll over into the walls.
    let edge: CGFloat
    /// Bare plastic above and below the insert.
    let cap: CGFloat
    /// Bare plastic along the opening edge, front and back.
    let rim: CGFloat

    init(kind: PlatformBand.Kind) {
        let spec = kind.spec
        width = spec.width
        height = spec.height
        depth = spec.spine
        corner = min(spec.corner, spec.cap - 0.5)
        edge = 1.5
        cap = spec.cap
        rim = kind.isSwitch ? 3 : 3.5
    }

    /// A flat panel of the insert, front or back: from where the hinge rolls over to the rim.
    var panel: CGFloat { width - rim - edge }
    var insertHeight: CGFloat { height - cap * 2 }
    /// The insert and its film stand this far off the plastic, clear of it at any angle.
    static let lift: CGFloat = 0.3
    /// The hinges' axes, in metres: where the faces roll over onto the spine, `hingeDepth` either
    /// side of the middle. The panels are `edge` thick, so open flat they line up with the spine.
    var hingeX: Float { Float(-width / 2 + edge) / 1000 }
    var hingeDepth: Float { Float(depth / 2 - edge) / 1000 }
    /// The spine's print, measured round the case: both rolled edges and the flat between.
    var spineRun: CGFloat { depth - edge * 2 + .pi * (edge + Self.lift) }
}

/// The meshes, made from a CaseSolid. Normals are given, so the rounded edges shade smoothly.
@MainActor
enum CaseMesh {
    enum Part: CaseIterable { case tray, spine, lid }

    private static let metre: Float = 0.001
    private static let lift = Float(CaseSolid.lift) * metre

    /// The walls all round, with the edges rolling into the faces. Texture coordinates: v runs
    /// across the wall, back (0) to front (1); u picks the seam (0.25) or, on the hinge, which is
    /// one piece, plain plastic (0.75).
    /// The tray and the lid each take their side of the seam; the spine is the hinge's straight run.
    static func walls(_ solid: CaseSolid, _ part: Part) throws -> MeshResource {
        let ring = outline(solid)
        let seam = ProfileStep(inset: 0, z: 0, out: 1, forward: 0)
        let whole = profile(solid)
        let across: [ProfileStep] = switch part {
        case .lid: whole.filter { $0.z > 0 } + [seam]
        case .tray: [seam] + whole.filter { $0.z < 0 }
        case .spine: whole
        }
        let depth = Float(solid.depth) * metre
        var positions: [SIMD3<Float>] = []
        var normals: [SIMD3<Float>] = []
        var coordinates: [SIMD2<Float>] = []
        for (point, outward) in ring {
            let column: Float = outward.x < -0.7 ? 0.75 : 0.25
            for step in across {
                let flat = point - outward * step.inset
                positions.append([flat.x, flat.y, step.z])
                normals.append(simd_normalize(SIMD3<Float>(outward.x * step.out, outward.y * step.out, step.forward)))
                coordinates.append([column, step.z / depth + 0.5])
            }
        }
        var indices: [UInt32] = []
        let rows = across.count
        for index in ring.indices {
            let next = (index + 1) % ring.count
            guard isHinge(ring[index].normal, ring[next].normal) == (part == .spine) else { continue }
            for row in 0..<(rows - 1) {
                let a = UInt32(index * rows + row), b = a + 1
                let d = UInt32(next * rows + row), c = d + 1
                indices += [a, b, c, a, c, d]
            }
        }
        return try mesh("walls", positions, normals, coordinates, indices)
    }

    /// The flat front and back, inside the rolled edges: the plastic under the film, seen in the
    /// caps and along the rim.
    static func face(_ solid: CaseSolid, _ part: Part) throws -> MeshResource {
        let side: Float = part == .lid ? 1 : -1
        var sheet = Sheet()
        sheet.fill(innerRing(solid), z: Float(solid.depth) * metre / 2 * side, facing: side)
        return try sheet.mesh("face")
    }

    /// What shows once the case is open: the panel's inner side, its wall and the rim that meets
    /// the other half; for the spine, its inner side.
    static func inside(_ solid: CaseSolid, _ part: Part) throws -> MeshResource {
        var sheet = Sheet()
        let depth = solid.hingeDepth
        if part == .spine {
            let top = Float(solid.height / 2 - solid.corner) * metre
            sheet.quad([solid.hingeX, -top, depth], [solid.hingeX, -top, -depth],
                       [solid.hingeX, top, -depth], [solid.hingeX, top, depth], normals: [1, 0, 0], [1, 0, 0])
            return try sheet.mesh("inside")
        }
        let side: Float = part == .lid ? 1 : -1
        let outer = outline(solid)
        let inner = innerRing(solid)
        sheet.fill(inner, z: depth * side, facing: -side)
        for index in outer.indices {
            let next = (index + 1) % outer.count
            let n = outer[index].normal, m = outer[next].normal
            guard !isHinge(n, m) else { continue } // open on the spine's side
            let a = inner[index], b = inner[next], c = outer[index].point, d = outer[next].point
            sheet.quad([a.x, a.y, 0], [b.x, b.y, 0], [b.x, b.y, depth * side], [a.x, a.y, depth * side],
                       normals: [-n.x, -n.y, 0], [-m.x, -m.y, 0])
            sheet.quad([a.x, a.y, 0], [b.x, b.y, 0], [d.x, d.y, 0], [c.x, c.y, 0],
                       normals: [0, 0, -side], [0, 0, -side])
        }
        return try sheet.mesh("inside")
    }

    /// The disc's printed side: a ring facing +z, the print laid flat over it.
    static func disc(radius: Float, hole: Float) throws -> MeshResource {
        var positions: [SIMD3<Float>] = []
        var coordinates: [SIMD2<Float>] = []
        var indices: [UInt32] = []
        let steps = 96
        for step in 0...steps {
            let angle = Float(step) / Float(steps) * 2 * .pi
            let way = SIMD2<Float>(cos(angle), sin(angle))
            for reach in [hole, radius] {
                positions.append([way.x * reach, way.y * reach, 0])
                coordinates.append(way * (reach / radius) / 2 + 0.5)
            }
            if step < steps {
                let a = UInt32(step * 2)
                indices += [a, a + 1, a + 3, a, a + 3, a + 2]
            }
        }
        return try mesh("disc", positions, Array(repeating: [0, 0, 1], count: positions.count), coordinates, indices)
    }

    /// The insert: one printed sheet, laid flat as [back | spine | front] (u from 0 to 1, read with
    /// the printed side facing you), wrapped from the back's rim round the hinge to the front's.
    /// Each part carries its own stretch of it; the rolled edges go with the spine.
    static func insert(_ solid: CaseSolid, _ part: Part) throws -> MeshResource {
        let halfWidth = Float(solid.width) * metre / 2
        let edge = Float(solid.edge) * metre
        let flat = Float(solid.depth) * metre / 2 - edge
        let free = halfWidth - Float(solid.rim) * metre   // where the sheet stops, by the rim
        let hinge = -halfWidth + edge                     // where the faces start to roll over
        let radius = edge + lift

        // The path round the case, from the back's rim to the front's.
        var path: [Stop] = []
        let panel = Float(solid.panel)
        let spine = Float(solid.spineRun)   // one millimetre of print per millimetre of path
        path.append(Stop(point: SIMD2(free, -flat - edge - lift), normal: SIMD2(0, -1), print: 0))
        let steps = 8
        // The spine's print covers both rolled edges and the flat between them.
        let arc = Float.pi / 2 * radius
        let spineRun = arc * 2 + flat * 2
        for step in 0...steps {   // back edge, rolling from the back onto the spine
            let angle = Float(step) / Float(steps) * .pi / 2
            let normal = SIMD2<Float>(-sin(angle), -cos(angle))
            let run = arc * Float(step) / Float(steps)
            path.append(Stop(point: SIMD2(hinge, -flat) + normal * radius, normal: normal, print: panel + spine * run / spineRun))
        }
        for step in 0...steps {   // front edge, rolling from the spine onto the front
            let angle = Float(step) / Float(steps) * .pi / 2
            let normal = SIMD2<Float>(-cos(angle), sin(angle))
            let run = arc + flat * 2 + arc * Float(step) / Float(steps)
            path.append(Stop(point: SIMD2(hinge, flat) + normal * radius, normal: normal, print: panel + spine * run / spineRun))
        }
        path.append(Stop(point: SIMD2(free, flat + edge + lift), normal: SIMD2(0, 1), print: panel * 2 + spine))

        switch part {
        case .tray: path = Array(path.prefix(2))
        case .spine: path = Array(path.dropFirst().dropLast())
        case .lid: path = Array(path.suffix(2))
        }

        let total = panel * 2 + spine
        let top = Float(solid.insertHeight) * metre / 2
        var positions: [SIMD3<Float>] = []
        var normals: [SIMD3<Float>] = []
        var coordinates: [SIMD2<Float>] = []
        for stop in path {
            for (y, v) in [(-top, Float(0)), (top, Float(1))] {
                positions.append([stop.point.x, y, stop.point.y])
                normals.append([stop.normal.x, 0, stop.normal.y])
                coordinates.append([stop.print / total, v])
            }
        }
        var indices: [UInt32] = []
        for index in 0..<(path.count - 1) {
            let a = UInt32(index * 2), d = a + 1   // bottom and top here
            let b = a + 2, c = a + 3               // bottom and top at the next stop
            indices += [a, b, c, a, c, d]
        }
        return try mesh("insert", positions, normals, coordinates, indices)
    }

    // MARK: - Shape

    /// The straight left-hand edge, between its two corners.
    private static func isHinge(_ a: SIMD2<Float>, _ b: SIMD2<Float>) -> Bool { a.x < -0.999 && b.x < -0.999 }

    /// The outline where the faces start to roll over; the panels' thickness in, too.
    private static func innerRing(_ solid: CaseSolid) -> [SIMD2<Float>] {
        outline(solid).map { $0.point - $0.normal * Float(solid.edge) * metre }
    }

    /// Plain plastic surfaces, put together piece by piece.
    private struct Sheet {
        var positions: [SIMD3<Float>] = []
        var normals: [SIMD3<Float>] = []
        var indices: [UInt32] = []

        /// A flat panel inside `ring`, facing +z or -z.
        mutating func fill(_ ring: [SIMD2<Float>], z: Float, facing side: Float) {
            let centre = UInt32(positions.count)
            positions.append([0, 0, z])
            positions += ring.map { SIMD3<Float>($0.x, $0.y, z) }
            normals += Array(repeating: SIMD3<Float>(0, 0, side), count: ring.count + 1)
            for index in ring.indices {
                let a = centre + 1 + UInt32(index)
                let b = centre + 1 + UInt32((index + 1) % ring.count)
                indices += side > 0 ? [centre, a, b] : [centre, b, a]
            }
        }

        /// Four corners in order round the quad; `n` is the normal at a and d, `m` at b and c.
        mutating func quad(_ a: SIMD3<Float>, _ b: SIMD3<Float>, _ c: SIMD3<Float>, _ d: SIMD3<Float>,
                           normals n: SIMD3<Float>, _ m: SIMD3<Float>) {
            let first = UInt32(positions.count)
            positions += [a, b, c, d]
            normals += [n, m, m, n]
            let faces = simd_dot(simd_cross(b - a, c - a), n) > 0
            indices += faces ? [first, first + 1, first + 2, first, first + 2, first + 3]
                             : [first, first + 2, first + 1, first, first + 3, first + 2]
        }

        @MainActor func mesh(_ name: String) throws -> MeshResource {
            try CaseMesh.mesh(name, positions, normals, Array(repeating: SIMD2<Float>(0.75, 0.5), count: positions.count), indices)
        }
    }

    /// A point across a wall: how far in from the outline, its depth, and its normal's outward
    /// and forward parts.
    private struct ProfileStep {
        let inset: Float
        let z: Float
        let out: Float
        let forward: Float
    }

    /// A point on the insert's path round the case, seen from above (x, z): its outward normal,
    /// and how far along the print it is, in millimetres.
    private struct Stop {
        let point: SIMD2<Float>
        let normal: SIMD2<Float>
        let print: Float
    }

    /// The outline seen from the front, anticlockwise from the right-hand edge, with each
    /// point's outward normal.
    private static func outline(_ solid: CaseSolid) -> [(point: SIMD2<Float>, normal: SIMD2<Float>)] {
        let radius = Float(solid.corner) * metre
        let a = Float(solid.width) * metre / 2 - radius
        let b = Float(solid.height) * metre / 2 - radius
        let centres: [SIMD2<Float>] = [[a, b], [-a, b], [-a, -b], [a, -b]]
        let steps = 8
        var ring: [(point: SIMD2<Float>, normal: SIMD2<Float>)] = []
        for (corner, centre) in centres.enumerated() {
            for step in 0...steps {
                let angle = (Float(corner) + Float(step) / Float(steps)) * .pi / 2
                let normal = SIMD2<Float>(cos(angle), sin(angle))
                ring.append((point: centre + normal * radius, normal: normal))
            }
        }
        return ring
    }

    /// Across a wall, from the front face to the back one.
    private static func profile(_ solid: CaseSolid) -> [ProfileStep] {
        let edge = Float(solid.edge) * metre
        let flat = Float(solid.depth) * metre / 2 - edge
        let steps = 5
        var rows: [ProfileStep] = []
        for (centre, start) in [(flat, Float(0)), (-flat, Float.pi / 2)] {
            for step in 0...steps {
                let angle = start + Float(step) / Float(steps) * .pi / 2
                rows.append(ProfileStep(inset: edge - edge * sin(angle), z: centre + edge * cos(angle), out: sin(angle), forward: cos(angle)))
            }
        }
        return rows
    }

    private static func mesh(_ name: String, _ positions: [SIMD3<Float>], _ normals: [SIMD3<Float>],
                             _ coordinates: [SIMD2<Float>], _ indices: [UInt32]) throws -> MeshResource {
        var descriptor = MeshDescriptor(name: name)
        descriptor.positions = MeshBuffers.Positions(positions)
        descriptor.normals = MeshBuffers.Normals(normals)
        descriptor.textureCoordinates = MeshBuffers.TextureCoordinates(coordinates)
        descriptor.primitives = .triangles(indices)
        return try MeshResource.generate(from: [descriptor])
    }
}
