public import Picture

extension Mockup.Editor.Style {
    /// The bar caret: a capsule `width` wide, centred on the left end of its cell, from `above` over the
    /// baseline to `below` under it, glowing.
    public struct Caret: Sendable, Hashable {
        public var color: Picture.Color

        public var width: Double

        public var above: Double

        public var below: Double

        /// The caret's glow; nil for none.
        public var glow: Picture.Glow?

        public init(color: Picture.Color, width: Double, above: Double, below: Double, glow: Picture.Glow?) {
            self.color = color
            self.width = width
            self.above = above
            self.below = below
            self.glow = glow
        }
    }
}
