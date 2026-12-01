public import Picture

extension Mockup.Editor {
    /// An editor at an instant: a moment for each line in order, a line without one hidden though it keeps its
    /// place; the current line, whose band is drawn and whose number takes the gutter's current colour; where
    /// the caret stands on it; and how much of the caret and of the whole editor shows.
    public struct Moment: Sendable, Hashable {
        public var lines: [Line]

        /// The current line, from 0; nil for none, which draws no band and no caret.
        public var current: Cardinal?

        /// The column the caret stands before on the current line, from 0; nil for the cell after the last of
        /// that line's standing glyphs, where its typing stands.
        public var column: Cardinal?

        /// How much of the caret shows, 0 to 1.
        public var caret: Double

        /// How much of the editor shows, 0 none, 1 all: it fades everything alike.
        public var shown: Double

        public init(_ lines: [Line], current: Cardinal? = nil, column: Cardinal? = nil, caret: Double = 0, shown: Double = 1) {
            self.lines = lines
            self.current = current
            self.column = column
            self.caret = caret
            self.shown = shown
        }
    }
}

extension Mockup.Editor.Moment {
    /// Nothing of the editor.
    public static let hidden = Self([], shown: 0)

    /// Some lines whole, with no current line and no caret.
    public static func resting(_ lines: Cardinal) -> Self {
        Self(Swift.Array(repeating: .resting, count: Int(clamping: lines)))
    }
}
