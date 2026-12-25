public import Picture
import Product_Macro

extension Mockup.Pointer {
    @Memberwise
    @frozen public struct Style: Hashable {
        public var fill: Picture.Color

        public var outline: Picture.Color

        public var pen: Double

        public var scale: Double

        public var press: Double
    }
}
