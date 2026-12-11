public import Picture
import Standard_Library_Extensions

extension Mockup {
    @frozen public struct Pointer: Sendable {
        public var tip: Picture.Plane.Point<2>
        public let shape: Picture.Plane.Path
        public let style: Style

        public init(at tip: Picture.Plane.Point<2>, shape: Picture.Plane.Path? = nil, style: Style) throws(Picture.Plane.Polygon.Error) {
            self.tip = tip
            if let shape {
                self.shape = shape
            } else {
                self.shape = try Self.arrow
            }
            self.style = style
        }
    }
}

extension Mockup.Pointer {
    public static var arrow: Picture.Plane.Path {
        get throws(Picture.Plane.Polygon.Error) {
            Picture.Plane.Path([
                try Picture.Plane.Polygon(vertices: [
                    Picture.Plane.Point<2>([0, 0]),
                    Picture.Plane.Point<2>([0, 34]),
                    Picture.Plane.Point<2>([8.5, 26.5]),
                    Picture.Plane.Point<2>([14, 39.5]),
                    Picture.Plane.Point<2>([20.5, 37]),
                    Picture.Plane.Point<2>([15, 24.5]),
                    Picture.Plane.Point<2>([26.5, 24.5]),
                ])
            ])
        }
    }

    public func scale(at moment: Moment) -> Double {
        style.scale * (1 - style.press * moment.pressed.clamped(to: 0...1))
    }
}
