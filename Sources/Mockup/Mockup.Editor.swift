public import Highlighting
public import Picture
import Titling

extension Mockup {
    /// Lines of source code as an editor shows them: each token in its role's colour, set in a monospace one
    /// line under another, with a gutter of line numbers to their left, a band behind the current line and a
    /// bar caret before a column of it.
    ///
    /// Every glyph takes one cell of the ink's advance, as a `Transcript`'s do: a token starts in the cell after
    /// the glyphs of the tokens before it on its line. The lines and their numbers are set once, when the
    /// editor is made.
    public struct Editor: Sendable {
        /// The lines, each its tokens in order, as `Highlighting` gives them.
        public let lines: [[Highlighting.Token]]
        /// The start of the first line's baseline: the left end of the code's first cell.
        public var place: Picture.Plane.Point<2>
        public let style: Style
        /// A cell's width: the ink's pitch at its size when its font is fixed pitch, and otherwise the advance of
        /// its capital M.
        public let advance: Double
        /// Each line's tokens as they are set, as rows of a transcript line: how many of the line's glyphs come
        /// before each, and its glyphs in its role's ink.
        let settings: [[Titling.Transcript.Row]]
        /// Each line's number, set in the gutter's ink.
        let numbers: [Typesetting.Text]

        /// An editor, its lines and their numbers set once: it fails as `Typesetting.Text` does for a token in its
        /// role's ink or a number in the gutter's.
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
    /// How many glyphs each line is set as, its tokens' `Typesetting.Text.length(of:)` together: what a line's
    /// typed share counts.
    public var lengths: [Cardinal] {
        lines.map { line in
            var length: Cardinal = 0
            for token in line { length += Typesetting.Text.length(of: token.text) }
            return length
        }
    }

    /// The left end of a cell on a line's baseline: the place moved right by the column's cells and down by the
    /// leading once for every line before it.
    public func cell(line: Cardinal, column: Cardinal) -> Picture.Plane.Point<2> {
        let x = place[0] + Double(Int(clamping: column)) * advance
        let y = place[1] + Double(Int(clamping: line)) * style.leading
        return Picture.Plane.Point<2>([x, y])
    }
}
