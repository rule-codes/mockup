public import Picture

extension Mockup {
    @frozen public struct Checkbox: Sendable, Hashable {
        public var place: Picture.Plane.Point<2>
        public var style: Style

        public init(at place: Picture.Plane.Point<2>, style: Style) {
            self.place = place
            self.style = style
        }
    }
}
