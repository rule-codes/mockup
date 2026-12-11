public import Picture

extension Mockup.Editor.Style {
    @frozen public struct Band: Sendable, Hashable {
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
