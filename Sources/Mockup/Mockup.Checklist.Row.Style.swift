public import Picture

extension Mockup.Checklist.Row {
    /// A row's look: its box and how far the box's center stands above the baseline; the name's ink, its gap
    /// from the box's center and how far left of its place it starts its slide; the tag's ink and how far its
    /// baseline stands below the row's.
    public struct Style: Sendable {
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
