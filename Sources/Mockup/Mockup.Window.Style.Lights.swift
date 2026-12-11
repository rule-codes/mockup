public import Picture

extension Mockup.Window.Style {
    @frozen public struct Lights: Sendable, Hashable {
        public var count: Cardinal
        public var radius: Double
        public var inset: Double
        public var step: Double
        public var color: Picture.Color

        public init(count: Cardinal, radius: Double, inset: Double, step: Double, color: Picture.Color) {
            self.count = count
            self.radius = radius
            self.inset = inset
            self.step = step
            self.color = color
        }
    }
}
