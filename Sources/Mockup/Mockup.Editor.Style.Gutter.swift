public import Picture

extension Mockup.Editor.Style {
    /// The line numbers: their ink, the colour of the current line's number, and the gap from a number's right
    /// end to the code's first cell.
    public struct Gutter: Sendable {
        public var ink: Picture.Ink

        public var current: Picture.Color

        public var gap: Double

        public init(ink: Picture.Ink, current: Picture.Color, gap: Double) {
            self.ink = ink
            self.current = current
            self.gap = gap
        }
    }
}
