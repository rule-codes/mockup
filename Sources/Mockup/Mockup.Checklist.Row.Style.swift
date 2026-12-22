public import Picture

extension Mockup.Checklist.Row {
    @frozen public struct Style {
        public var box: Mockup.Checkbox.Style
        public var rise: Double
        public var name: Picture.Ink
        public var gap: Double
        public var slide: Double
        public var tag: Picture.Ink
        public var drop: Double

        public init(
            box: Mockup.Checkbox.Style,
            rise: Double,
            name: Picture.Ink,
            gap: Double,
            slide: Double,
            tag: Picture.Ink,
            drop: Double
        ) {
            self.box = box
            self.rise = rise
            self.name = name
            self.gap = gap
            self.slide = slide
            self.tag = tag
            self.drop = drop
        }
    }
}

extension Mockup.Checklist.Row.Style: Swift.Equatable {}
