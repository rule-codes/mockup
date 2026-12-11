public import Picture

extension Mockup {
    @frozen public struct Spinner: Sendable, Hashable {
        public var place: Picture.Plane.Point<2>

        public var radius: Double
        public var style: Style

        public var mask: Picture?

        public init(at place: Picture.Plane.Point<2>, radius: Double, style: Style, mask: Picture? = nil) {
            self.place = place
            self.radius = radius
            self.style = style
            self.mask = mask
        }
    }
}

extension Mockup.Spinner {
    public func arc(at moment: Moment) -> Picture.Plane.Path? {
        let filled = Swift.min(moment.filled, 1)
        guard filled > 0, radius > 0 else { return nil }
        guard filled < 1 else { return Mockup.circle(at: place, radius: radius) }
        let start = 2 * Double.pi * moment.turn - Double.pi / 2
        return Picture.Plane.Arc(center: place, radius: .quantized(radius), start: Angle.Radian.Value(start), end: Angle.Radian.Value(start + 2 * Double.pi * filled)).map { Picture.Plane.Path($0) }
    }

    public var spared: Picture {
        mask ?? [.fill(Mockup.circle(at: place, radius: Swift.max(radius - style.pen / 2, 0)), .solid(.white))]
    }
}
