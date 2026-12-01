import Numeric
public import Picture

extension Mockup.Pointer {
    /// The way a pointer drags a thing from a point to a point, bowed as its style says between them, and where the
    /// thing is at a moment of the drag.
    public struct Drag: Sendable, Hashable {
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
    /// Where the dragged thing is at a moment: on the straight line between the ends at the moment's share of the
    /// way, lowered by the style's bow times the sine of half a turn's share.
    public func place(at moment: Moment) -> Picture.Plane.Point<2> {
        let share = moment.along
        return Picture.Plane.Point<2>([
            from[0] + (to[0] - from[0]) * share,
            from[1] + (to[1] - from[1]) * share + style.bow * Double.sin(Double.pi * share),
        ])
    }
}
