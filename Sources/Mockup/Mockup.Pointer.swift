public import Picture
import Standard_Library_Extensions

extension Mockup {
    /// A pointer, the arrow a mouse moves, with its tip at a point: shown, moved and pressed by its moments.
    public struct Pointer: Sendable {
        /// Where the tip is.
        public var tip: Picture.Plane.Point<2>
        /// The pointer's outline with its tip at the origin, y down, at scale one.
        public let shape: Picture.Plane.Path
        public let style: Style

        public init(at tip: Picture.Plane.Point<2>, shape: Picture.Plane.Path = Self.arrow, style: Style) {
            self.tip = tip
            self.shape = shape
            self.style = style
        }
    }
}

extension Mockup.Pointer {
    /// The arrow pointer: its tip at the origin, its left edge straight down 34 long, its tail to the lower
    /// right, about 27 wide and 40 tall at scale one.
    public static let arrow = Picture.Plane.Path([
        Picture.Plane.Polygon(vertices: [
            Picture.Plane.Point<2>([0, 0]),
            Picture.Plane.Point<2>([0, 34]),
            Picture.Plane.Point<2>([8.5, 26.5]),
            Picture.Plane.Point<2>([14, 39.5]),
            Picture.Plane.Point<2>([20.5, 37]),
            Picture.Plane.Point<2>([15, 24.5]),
            Picture.Plane.Point<2>([26.5, 24.5]),
        ])
    ])

    /// The pointer's scale at a moment: its style's scale, less its press's share of it as far as it is pressed.
    public func scale(at moment: Moment) -> Double {
        style.scale * (1 - style.press * moment.pressed.clamped(to: 0...1))
    }
}
