public import Picture
import Product_Macro

extension Mockup.Editor.Style {
    @Memberwise
    @frozen public struct Band: Hashable {
        public var plate: Picture.Plate

        public var left: Double

        public var right: Double

        public var above: Double

        public var below: Double
    }
}
