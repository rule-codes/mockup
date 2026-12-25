public import Picture
import Product_Macro

extension Mockup.Checklist.Row {
    @Memberwise
    @frozen public struct Style {
        public var box: Mockup.Checkbox.Style
        public var rise: Double
        public var name: Picture.Ink
        public var gap: Double
        public var slide: Double
        public var tag: Picture.Ink
        public var drop: Double
    }
}

extension Mockup.Checklist.Row.Style: Swift.Equatable {}

extension Mockup.Checklist.Row.Style: Swift.Hashable {}
