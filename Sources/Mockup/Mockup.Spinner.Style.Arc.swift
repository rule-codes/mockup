public import Picture

extension Mockup.Spinner.Style {
    /// The arc that turns and fills: its colour, and its glow, its flash added at the moment's flash; nil for
    /// none.
    public struct Arc: Sendable, Hashable {
        public var color: Picture.Color

        public var glow: Picture.Glow?

        public init(color: Picture.Color, glow: Picture.Glow?) {
            self.color = color
            self.glow = glow
        }
    }
}
