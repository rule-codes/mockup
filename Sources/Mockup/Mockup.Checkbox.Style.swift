public import Picture

extension Mockup.Checkbox {
    @frozen public struct Style: Sendable, Hashable {
        public var half: Double
        public var radius: Double
        public var pen: Double
        public var edge: Picture.Color
        public var fill: Picture.Color
        public var least: Double
        public var glow: Picture.Glow?

        public var overshoot: Double

        public var tick: [Picture.Plane.Point<2>]
        public var mark: Picture.Color
        public var weight: Double

        public init(
            half: Double,
            radius: Double,
            pen: Double,
            edge: Picture.Color,
            fill: Picture.Color,
            least: Double,
            glow: Picture.Glow?,
            overshoot: Double,
            tick: [Picture.Plane.Point<2>],
            mark: Picture.Color,
            weight: Double
        ) {
            self.half = half
            self.radius = radius
            self.pen = pen
            self.edge = edge
            self.fill = fill
            self.least = least
            self.glow = glow
            self.overshoot = overshoot
            self.tick = tick
            self.mark = mark
            self.weight = weight
        }
    }
}
