public import Picture
import Product_Macro

extension Mockup.Window {
    @Memberwise
    @frozen public struct Style {
        public var title: Picture.Ink

        public var plate: Picture.Plate

        public var bar: Double

        public var rule: Picture.Color

        public var line: Double

        public var lights: Lights
    }
}

extension Mockup.Window.Style: Swift.Equatable {}

extension Mockup.Window.Style: Swift.Hashable {}
