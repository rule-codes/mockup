public import Highlighting
public import Picture
import Titling

extension Mockup {
    // swift-linter:disable:next unfrozen public type
    // REASON: stored properties `settings` and `numbers` have types from the internally imported Titling and Typesetting.
    public struct Editor: Sendable {
        public let lines: [[Highlighting.Token]]
        public var place: Picture.Plane.Point<2>
        public let style: Style
        public let advance: Double
        let settings: [[Titling.Transcript.Row]]
        let numbers: [Typesetting.Text]

        public init(_ lines: [[Highlighting.Token]], at place: Picture.Plane.Point<2>, style: Style) throws(Typesetting.Error) {
            self.lines = lines
            self.place = place
            self.style = style
            self.advance = try style.ink.cell
            var settings: [[Titling.Transcript.Row]] = []
            var numbers: [Typesetting.Text] = []
            for (index, line) in lines.enumerated() {
                var rows: [Titling.Transcript.Row] = []
                var start = 0
                for token in line {
                    rows.append(Titling.Transcript.Row(start: Cardinal(UInt(start)), text: try style.ink(token.role).text(token.text)))
                    start += Int(bitPattern: Typesetting.Text.length(of: token.text))
                }
                settings.append(rows)
                numbers.append(try style.gutter.ink.text(Swift.String(index + 1)))
            }
            self.settings = settings
            self.numbers = numbers
        }
    }
}

extension Mockup.Editor {
    public var lengths: [Cardinal] {
        lines.map { line in
            var length: Cardinal = 0
            for token in line { length += Typesetting.Text.length(of: token.text) }
            return length
        }
    }

    public func cell(line: Cardinal, column: Cardinal) -> Picture.Plane.Point<2> {
        let x = place[0] + Double(Int(clamping: column)) * advance
        let y = place[1] + Double(Int(clamping: line)) * style.leading
        return Picture.Plane.Point<2>([x, y])
    }
}

extension Mockup.Editor: Swift.Equatable {}

extension Mockup.Editor: Swift.Hashable {}
