public import Picture

extension Mockup.Editor {
    @frozen public struct Moment: Sendable, Hashable {
        public var lines: [Line]

        public var current: Cardinal?

        public var column: Cardinal?

        public var caret: Double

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
    public static let hidden = Self([], shown: 0)

    public static func resting(_ lines: Cardinal) -> Self {
        Self(Swift.Array(repeating: .resting, count: Int(clamping: lines)))
    }
}
