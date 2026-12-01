public import Picture

extension Mockup.Pointer {
    /// A pointer's look: its fill, its outline's colour and pen, its scale, and the share of its size it
    /// shrinks by when fully pressed. The pen is drawn at the pointer's scale.
    public struct Style: Sendable, Hashable {
        public var fill: Picture.Color

        public var outline: Picture.Color

        public var pen: Double

        public var scale: Double

        public var press: Double

        public init(fill: Picture.Color, outline: Picture.Color, pen: Double, scale: Double, press: Double) {
            self.fill = fill
            self.outline = outline
            self.pen = pen
            self.scale = scale
            self.press = press
        }
    }
}
