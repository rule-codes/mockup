import Highlighting
import Picture
import Picture_Test_Support
import Testing
import Timeline

@testable import Mockup

/// Each component drawn at a few moments in the in-memory fonts, held to a digest of the picture's canonical
/// bytes recorded from the drawing before the components were reworked: `Picture.digest` of Picture Test Support,
/// FNV-1a of `Picture.Coder`'s bytes.
@Suite struct `Fixture Tests` {
    static let sans = Fonts.sans
    static let mono = Fonts.mono

    static func pictures() throws -> [(Swift.String, Picture)] {
        var drawn: [(Swift.String, Picture)] = []
        let box = Mockup.Checkbox.Style(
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
        let checkbox = Mockup.Checkbox(at: Picture.Plane.Point<2>([50, 50]), style: box)
        drawn.append(("checkbox ticked", Picture(checkbox, at: .ticked)))
        drawn.append(("checkbox landing", Picture(checkbox, at: .init(box: 1.1, filled: 0.6, stroke: 0.5, flash: 0.7))))

        let checklist = try Mockup.Checklist(
            [.init("Shape", tag: "Bezier"), .init("Type", tag: "OpenType"), .init("Colour")],
            layout: .init(left: 40, right: 400, first: 170, pitch: 44),
            style: .init(box: box, rise: 8, name: Picture.Ink(sans, 20), gap: 26, slide: 12, tag: Picture.Ink(sans, 14, Picture.Color(hex: 0xFFFF00)), drop: -1)
        )
        drawn.append(("checklist resting", Picture(checklist, at: .resting(3))))
        drawn.append(("checklist ticking", Picture(checklist, at: .init(rows: [.resting, .init(box: .init(box: 1, filled: 1, stroke: 0.4), named: 0.5, tagged: 0.5)]))))
        drawn.append(("row alone", Picture(checklist.rows[1], at: .init(box: .ticked, named: 0.6, tagged: 0.5))))

        let spinner = Mockup.Spinner(
            at: Picture.Plane.Point<2>([100, 80]),
            radius: 40,
            style: .init(
                pen: 8,
                track: .init(color: Picture.Color(gray: 1, alpha: 0.2)),
                arc: .init(color: Picture.Color(hex: 0xFF8800), glow: .init(deviation: 6, strength: 0.4, flash: 0.6))
            )
        )
        drawn.append(("spinner resting", Picture(spinner, at: .resting)))
        drawn.append(("spinner turning", Picture(spinner, at: .init(shown: 0.7, turn: 0.3, filled: 0.4, flash: 0.5))))

        let window = try Mockup.Window(
            "~/film zsh",
            in: Picture.Plane.Rectangle(llx: 10, lly: 10, urx: 410, ury: 310),
            style: .init(
                title: Picture.Ink(sans, 14),
                plate: .init(surface: .fill(Picture.Color(gray: 0.1)), corners: .continuous(14, exponent: 5), edge: .init(color: .white, pen: 2)),
                bar: 30,
                rule: .white,
                line: 2,
                lights: .init(count: 3, radius: 5, inset: 20, step: 16, color: Picture.Color(hex: 0xFF0000))
            )
        )
        drawn.append(("window resting", Picture(window, at: .resting)))
        drawn.append(("window fading", Picture(window, at: .init(shown: 0.5))))

        let editor = try Mockup.Editor(
            [
                [.init(text: "let", role: .keyword), .init(text: " a = ", role: .plain), .init(text: "\"b\"", role: .string)],
                [.init(text: "a", role: .declarationOther), .init(text: ".count", role: .systemMember)],
            ],
            at: Picture.Plane.Point<2>([80, 60]),
            style: .init(
                ink: Picture.Ink(mono, 20, Picture.Color(gray: 0.2)),
                palette: [.keyword: Picture.Color(hex: 0xC4246E), .string: Picture.Color(hex: 0xCA2C1C), .systemMember: Picture.Color(hex: 0x8B0099)],
                faces: [.keyword: sans],
                leading: 30,
                gutter: .init(ink: Picture.Ink(sans, 16, Picture.Color(gray: 0.7)), current: Picture.Color(gray: 0.2), gap: 14),
                band: .init(plate: .init(surface: .fill(Picture.Color(gray: 0.93)), corners: .circular(5)), left: 60, right: 400, above: 20, below: 8),
                caret: .init(color: Picture.Color(hex: 0x007AFF), width: 2, above: 18, below: 6, glow: .init(deviation: 3, strength: 0.4))
            )
        )
        drawn.append(("editor resting", Picture(editor, at: .resting(2))))
        drawn.append(("editor typing", Picture(editor, at: .init([.resting, .init(shown: 0.8, typed: 0.5)], current: 1, caret: 1, shown: 0.9))))
        return drawn
    }

    static let recorded: [Swift.String: UInt64] = [
        "row alone": 121_131_787_219_952_374,
        "checkbox ticked": 15_411_731_300_236_171_993,
        "checkbox landing": 13_458_625_614_396_873_623,
        "checklist resting": 10_713_502_996_373_855_370,
        "checklist ticking": 13_477_932_129_299_334_404,
        "spinner resting": 10_239_633_660_456_688_104,
        "spinner turning": 17_978_817_429_397_278_936,
        "window resting": 1_459_580_017_721_967_195,
        "window fading": 8_126_479_176_690_120_877,
        "editor resting": 18_335_798_538_282_801_140,
        "editor typing": 10_312_743_557_877_850_910,
    ]

    @Test func `each component draws the picture recorded for it`() throws {
        for (name, picture) in try Self.pictures() {
            let digest = picture.digest
            #expect(digest != 0, "\(name) is written whole")
            #expect(Self.recorded[name] == digest, "\(name): \(digest)")
        }
    }
}
