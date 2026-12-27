import Highlighting
import Picture
import Testing

@testable import Mockup

@Suite struct `Editor Tests` {
    static let keyword = Picture.Color(hex: 0xC4246E)
    static let string = Picture.Color(hex: 0xCA2C1C)
    static let plain = Picture.Color(hex: 0x322529)

    static func style(band: Picture.Plate = .init(surface: .fill(Picture.Color(gray: 0.93)), corners: .circular(5))) -> Mockup.Editor.Style {
        Mockup.Editor.Style(
            ink: Picture.Ink(font: Fonts.mono, size: 20, color: plain),
            palette: [.keyword: keyword, .string: string],
            faces: [.keyword: Fonts.sans],
            leading: 30,
            gutter: .init(ink: Picture.Ink(font: Fonts.sans, size: 16, color: Picture.Color(gray: 0.7)), current: plain, gap: 12),
            band: .init(plate: band, left: 60, right: 400, above: 20, below: 8),
            caret: .init(color: Picture.Color(hex: 0x007AFF), width: 2, above: 18, below: 6, glow: nil)
        )
    }

    static let lines: [[Highlighting.Token]] = [
        [
            .init(text: "let", role: .keyword), .init(text: " a ", role: .plain), .init(text: "=", role: .plain),
            .init(text: " ", role: .plain), .init(text: "\"b\"", role: .string),
        ],
        [.init(text: "a", role: .declarationOther)],
    ]

    static let place = Picture.Plane.Point<2>([100, 50])

    static func editor(_ lines: [[Highlighting.Token]] = lines, style: Mockup.Editor.Style = style()) throws -> Mockup.Editor {
        try Mockup.Editor(lines, at: place, style: style)
    }

    static func fills(_ picture: Picture) -> [(transform: Picture.Transform, color: Picture.Color)] {
        picture.elements.flatMap { element -> [(transform: Picture.Transform, color: Picture.Color)] in
            switch element {
            case .group(let group):
                guard case .shape(let shape) = group.content.elements.first, case .solid(let color) = shape.fill?.paint else { return [] }
                return [(group.transform, color)]

            case .layer(let layer): return fills(layer.content)

            default: return []
            }
        }
    }

    @Test func `a cell is the ink's pitch, and each line is as long as its tokens' glyphs`() throws {
        let editor = try Self.editor()
        #expect(editor.advance == 12)
        #expect(editor.lengths == [11, 1])
        #expect(editor.cell(line: 1, column: 3) == Picture.Plane.Point<2>([136, 80]))
    }

    @Test func `each token starts in the cell after the glyphs before it, in its role's colour and face`() throws {
        let editor = try Self.editor()
        let picture = Picture(editor, at: .resting(1))
        let fills = Self.fills(picture).filter { $0.transform.translation[0] >= 100 }
        #expect(fills.map(\.transform) == [100.0, 136, 172, 184, 196].map { Picture.Transform.translation(x: $0, y: 50) })
        #expect(fills.map(\.color) == [Self.keyword, Self.plain, Self.plain, Self.plain, Self.string])
        #expect(editor.style.ink(.keyword).font == Fonts.sans)
        #expect(editor.style.ink(.number).color == Self.plain)
        #expect(editor.style.ink(.number).font == Fonts.mono)
    }

    @Test func `a typed line shows the glyphs its share stands, as the line of only those glyphs would`() throws {
        let editor = try Self.editor()
        let prefixes: [Int: [Highlighting.Token]] = [
            2: [.init(text: "le", role: .keyword)],
            5: [.init(text: "let", role: .keyword), .init(text: " a", role: .plain)],
            9: Self.lines[0].dropLast() + [.init(text: "\"", role: .string)],
        ]
        for (k, prefix) in prefixes {
            let typed = Picture(editor, at: .init([.init(typed: Double(k) / 11)]))
            let alone = Picture(try Self.editor([prefix]), at: .resting(1))
            #expect(typed == alone, "\(k) glyphs")
        }
    }

    @Test func `a blank line has its number and no code, and the caret stands at its start`() throws {
        let editor = try Self.editor([Self.lines[1], []])
        #expect(editor.lengths == [1, 0])
        let picture = Picture(editor, at: .init([.resting, .resting], current: 1, caret: 1))
        let fills = Self.fills(picture)
        #expect(fills.filter { $0.transform.translation[0] < 100 }.count == 2)
        #expect(fills.filter { $0.transform.translation[0] >= 100 }.map { $0.transform.translation[1] } == [50])
        let bar = Picture.Plane.Rectangle(llx: 99, lly: 62, urx: 101, ury: 86)
        #expect(picture.elements.last == .fill(Picture.Corners.capsule.path(bar), .solid(editor.style.caret.color)))
    }

    @Test func `hidden draws nothing, resting the lines whole with no band or caret`() throws {
        let editor = try Self.editor()
        #expect(Picture(editor, at: .hidden) == .empty)
        #expect(Picture(editor, at: .init([.resting], shown: 0)) == .empty)
        #expect(Picture(editor, at: .resting(2)) == Picture(editor, at: .init([.resting, .resting])))
        #expect(Picture(editor, at: .resting(2)) != .empty)
        let band = try Self.editor(style: Self.style(band: .init(surface: .fill(.white), corners: .circular(5))))
        #expect(Picture(band, at: .resting(2)) == Picture(editor, at: .resting(2)))
    }

    @Test func `the current line has its band and the caret stands before its column, or where its typing stands`() throws {
        let style = Self.style()
        let editor = try Self.editor()
        let current = Picture(editor, at: .init([.resting, .resting], current: 1))
        let rectangle = Picture.Plane.Rectangle(llx: 40, lly: 60, urx: 500, ury: 88)
        #expect(Swift.Array(current.elements.prefix(1)) == style.band.plate.elements(rectangle))
        let caret = Picture(editor, at: .init([.resting, .resting], current: 0, column: 2, caret: 1))
        let bar = Picture.Plane.Rectangle(llx: 123, lly: 32, urx: 125, ury: 56)
        #expect(caret.elements.last == .fill(Picture.Corners.capsule.path(bar), .solid(style.caret.color)))
        let typing = Picture(editor, at: .init([.init(typed: 4 / 11)], current: 0, caret: 1))
        let after = Picture.Plane.Rectangle(llx: 147, lly: 32, urx: 149, ury: 56)
        #expect(typing.elements.last == .fill(Picture.Corners.capsule.path(after), .solid(style.caret.color)))
    }

    @Test func `the current line's number takes the gutter's current colour, its right end the gap left of the code`() throws {
        let editor = try Self.editor()
        let picture = Picture(editor, at: .init([.resting, .resting], current: 1))
        let numbers = Self.fills(picture).filter { $0.transform.translation[0] < 100 }
        #expect(numbers.map(\.color) == [Picture.Color(gray: 0.7), Self.plain])
        let ends = editor.numbers.map { 88 - $0.point(at: .trailing)[0] }
        #expect(numbers.map { $0.transform.translation[0] } == ends)
    }

    @Test func `a line hidden draws nothing, and the lines after it keep their places`() throws {
        let editor = try Self.editor()
        let hidden = Self.fills(Picture(editor, at: .init([.hidden, .resting])))
        let whole = Self.fills(Picture(editor, at: .resting(2)))
        #expect(hidden.count == 2)
        #expect(hidden.map(\.transform) == whole.suffix(2).map(\.transform))
    }

    @Test func `a current line past the last has no band and no caret`() throws {
        let editor = try Self.editor()
        for current: Cardinal in [2, .max] {
            #expect(Picture(editor, at: .init([.resting, .resting], current: current, caret: 1)) == Picture(editor, at: .resting(2)))
        }
    }

    @Test func `the caret of a current line the moment does not reach stands at that line's start`() throws {
        let editor = try Self.editor()
        let picture = Picture(editor, at: .init([.resting], current: 1, caret: 1))
        let bar = Picture.Plane.Rectangle(llx: 99, lly: 62, urx: 101, ury: 86)
        #expect(picture.elements.last == .fill(Picture.Corners.capsule.path(bar), .solid(editor.style.caret.color)))
    }

    @Test func `a break inside a token has no cell, so the token after it starts where the glyphs end`() throws {
        let editor = try Self.editor([[.init(text: "a\nb", role: .plain), .init(text: "é", role: .plain), .init(text: "c", role: .plain)]])
        #expect(editor.lengths == [4])
        let code = Self.fills(Picture(editor, at: .resting(1))).filter { $0.transform.translation[0] >= 100 }
        #expect(code.map { $0.transform.translation[0] } == [100, 124, 136])
    }
}
