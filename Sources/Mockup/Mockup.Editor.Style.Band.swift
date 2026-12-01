public import Picture

extension Mockup.Editor.Style {
    /// The band behind the current line: a plate from `left` left of the code's first cell to `right` right of
    /// it, and from `above` over the line's baseline to `below` under it.
    public struct Band: Sendable, Hashable {
        public var plate: Picture.Plate

        public var left: Double

        public var right: Double

        public var above: Double

        public var below: Double

        public init(plate: Picture.Plate, left: Double, right: Double, above: Double, below: Double) {
            self.plate = plate
            self.left = left
            self.right = right
            self.above = above
            self.below = below
        }
    }
}
