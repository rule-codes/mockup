import Numeric
public import Picture

extension Mockup.Pointer {
    @frozen public struct Drag: Sendable, Hashable {
        public var from: Picture.Plane.Point<2>
        public var to: Picture.Plane.Point<2>
        public let style: Style

        public init(from: Picture.Plane.Point<2>, to: Picture.Plane.Point<2>, style: Style) {
            self.from = from
            self.to = to
            self.style = style
        }
    }
}

extension Mockup.Pointer.Drag {
    public func place(at moment: Moment) -> Picture.Plane.Point<2> {
        let share = moment.along
        return Picture.Plane.Point<2>([
            from[0] + (to[0] - from[0]) * share,
            from[1] + (to[1] - from[1]) * share + style.bow * Double.sin(Double.pi * share),
        ])
    }
}
