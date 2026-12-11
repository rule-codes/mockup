public import Picture

extension Mockup.Editor.Style {
    @frozen public struct Caret: Sendable, Hashable {
        public var color: Picture.Color

        public var width: Double

        public var above: Double

        public var below: Double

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
