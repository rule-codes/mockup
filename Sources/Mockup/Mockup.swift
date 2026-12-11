import Picture

@frozen public enum Mockup {}

extension Mockup {
    static func circle(at center: Picture.Plane.Point<2>, radius: Double) -> Picture.Plane.Path {
        do {
            return Picture.Plane.Path(try Picture.Plane.Circle(center: center, radius: .quantized(radius)))
        } catch {
            return Picture.Plane.Path(subpaths: [])
        }
    }
}
