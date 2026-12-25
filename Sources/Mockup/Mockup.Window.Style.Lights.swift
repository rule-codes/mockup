public import Picture
import Product_Macro

extension Mockup.Window.Style {
    @Memberwise
    @frozen public struct Lights: Hashable {
        public var count: Cardinal
        public var radius: Double
        public var inset: Double
        public var step: Double
        public var color: Picture.Color
    }
}
