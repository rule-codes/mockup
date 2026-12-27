import Picture
import Picture_Test_Support
import Testing

@testable import Mockup

@Suite struct `Graphics Tests` {
    static let glass = Picture.Glass(
        .body(.init(index: 1.5)),
        tint: Picture.Color(gray: 1, alpha: 0.1),
        frost: 4
    )

    static let glassy = Picture.Surface.glass(glass, thickness: 12, boundary: 14, distance: 10)

    static func pane(in picture: Picture) -> Picture.Glass.Pane? {
        for element in picture.elements {
            switch element {
            case .pane(let pane): return pane
            case .group(let group): if let pane = pane(in: group.content) { return pane }
            case .layer(let layer): if let pane = pane(in: layer.content) { return pane }
            default: continue
            }
        }
        return nil
    }

    static func box() -> Mockup.Checkbox.Style {
        Mockup.Checkbox.Style(
            half: 12,
            radius: 4,
            pen: 2,
            edge: .white,
            fill: Picture.Color(hex: 0x00FF00),
            least: 0.1,
            glow: .init(deviation: 6, strength: 0.25, flash: 0.75),
            overshoot: 1.2,
            tick: [Picture.Plane.Point<2>([-6, 0]), Picture.Plane.Point<2>([-2, 5]), Picture.Plane.Point<2>([6, -5])],
            mark: .black,
            weight: 3
        )
    }

    static func checklist(_ font: ISO.`14496`.`22`.FontFile) throws -> Mockup.Checklist {
        try Mockup.Checklist(
            [.init("Shape", tag: "Bézier"), .init("Type", tag: "OpenType"), .init("Colour")],
            layout: .init(left: 40, right: 400, first: 170, pitch: 44),
            style: .init(box: box(), rise: 8, name: Picture.Ink(font, 20), gap: 26, slide: 12, tag: Picture.Ink(font, 14, Picture.Color(hex: 0xFFFF00)), drop: -1)
        )
    }

    @Test func `a checklist's rows sit on its layout's pitch, each box its rise above its row's baseline`() throws {
        let checklist = try Self.checklist(Fonts.sans)
        let rows = checklist.rows
        #expect(rows.map(\.baseline) == [170, 214, 258])
        #expect(rows.allSatisfy { $0.checkbox.place == Picture.Plane.Point<2>([40 + 12, $0.baseline - 8]) })
        #expect(Picture(checklist, at: .hidden) == .empty)
        #expect(Picture(checklist, at: .resting(3)).elements.count == 3)
        #expect(Picture(checklist, at: .resting(3)) != Picture(checklist, at: .resting(2)))
        #expect(Picture(checklist, at: .resting(3)).elements == rows.map { .group(Picture.Group(Picture($0, at: .resting))) })
    }

    @Test func `a glow is swift-picture's glow at its strength, its flash added by share, and there is none without one`() {
        let glow = Picture.Glow(deviation: 4, strength: 0.25, flash: 0.5)
        #expect(glow.strength(flash: 0.5) == 0.5)
        #expect(glow.strength(flash: 1, adding: 0.25) == 1)
        let square: Picture = [.fill(Picture.Plane.Path(Picture.Plane.Rectangle(llx: 0, lly: 0, urx: 10, ury: 10)), .solid(.white))]
        #expect(glow.applied(to: square) == square.glow(deviation: 4, strength: 0.25))
        #expect(glow.applied(to: square, strength: 0.75, sparing: square) == square.glow(deviation: 4, strength: 0.75, sparing: square))
        var style = Self.box()
        style.glow = nil
        let bare = Picture(Mockup.Checkbox(at: Picture.Plane.Point<2>([50, 50]), style: style), at: .init(box: 1, filled: 1, flash: 1))
        #expect(bare.elements.count == 2)
        #expect(bare.elements.allSatisfy { if case .layer = $0 { false } else { true } })
    }

    @Test func `a box springs, fills and is ticked by its moment, and draws nothing hidden`() {
        let checkbox = Mockup.Checkbox(at: Picture.Plane.Point<2>([50, 50]), style: Self.box())
        #expect(Picture(checkbox, at: .hidden) == .empty)
        #expect(Picture(checkbox, at: .resting).elements.count == 1)
        #expect(Picture(checkbox, at: .ticked).elements.count == 4)
        #expect(Picture(checkbox, at: .init(box: 2)) == Picture(checkbox, at: .init(box: 1.2)))
    }

    @Test func `a window's body stands under its bar, and a window hidden draws nothing`() throws {
        let window = try Mockup.Window(
            "~/film — zsh",
            in: Picture.Plane.Rectangle(llx: 10, lly: 10, urx: 410, ury: 310),
            style: .init(
                title: Picture.Ink(Fonts.sans, 14),
                plate: .init(surface: .fill(.clear), corners: .circular(12), edge: .init(color: .white, pen: 2)),
                bar: 30,
                rule: .white,
                line: 2,
                lights: .init(count: 3, radius: 5, inset: 20, step: 16, color: Picture.Color(hex: 0xFF0000))
            )
        )
        #expect(window.body == Picture.Plane.Rectangle(llx: 10, lly: 42, urx: 410, ury: 310))
        #expect(Picture(window, at: .hidden) == .empty)
        #expect(Picture(window, at: .resting).elements.count == 6)
    }

    @Test func `a window's body of glass is a pane over its frame with its corners`() throws {
        let frame = Picture.Plane.Rectangle(llx: 10, lly: 10, urx: 410, ury: 310)
        let window = try Mockup.Window(
            "~/film — zsh",
            in: frame,
            style: .init(
                title: Picture.Ink(Fonts.sans, 14),
                plate: .init(surface: Self.glassy, corners: .continuous(14, exponent: 5), edge: .init(color: .white, pen: 2)),
                bar: 30,
                rule: .white,
                line: 2,
                lights: .init(count: 3, radius: 5, inset: 20, step: 16, color: Picture.Color(hex: 0xFF0000))
            )
        )
        let pane = try #require(Self.pane(in: Picture(window, at: .resting)))
        #expect(pane.region == .superellipse(.init(frame, radius: 14, exponent: 5)))
    }

    @Test func `a row whose box is hidden draws nothing, its name and tag included`() throws {
        let row = try Self.checklist(Fonts.sans).rows[0]
        #expect(Picture(row, at: .init(box: .hidden, named: 1, tagged: 1)) == .empty)
    }

    @Test func `a window has as many lights as its style counts, and a light without a radius draws no shape`() throws {
        func lights(_ count: Cardinal, radius: Double) throws -> [Picture.Shape] {
            let color = Picture.Color(hex: 0xFF0000)
            let window = try Mockup.Window(
                "zsh",
                in: Picture.Plane.Rectangle(llx: 10, lly: 10, urx: 410, ury: 310),
                style: .init(
                    title: Picture.Ink(Fonts.sans, 14),
                    plate: .init(surface: .fill(.clear), corners: .circular(12)),
                    bar: 30,
                    rule: .white,
                    line: 2,
                    lights: .init(count: count, radius: radius, inset: 20, step: 16, color: color)
                )
            )
            return `Law Tests`.shapes(Picture(window, at: .resting)).filter { $0.fill == .init(.solid(color)) }
        }
        #expect(try lights(0, radius: 5).isEmpty)
        let three = try lights(3, radius: 5)
        #expect(try three.map { try #require($0.path.boundingBox).llx.underlying } == [25, 41, 57])
        #expect(try lights(1, radius: -1).allSatisfy(\.path.subpaths.isEmpty))
    }
}
