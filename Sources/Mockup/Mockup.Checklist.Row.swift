public import Picture

extension Mockup.Checklist {
    @frozen public struct Row {
        public let item: Item
        public var left: Double
        public var right: Double
        public var baseline: Double
        public let style: Style
        let name: Typesetting.Text
        let tag: Typesetting.Text
        let typed: [Picture.Plane.Path]

        public init(_ item: Item, left: Double, right: Double, baseline: Double, style: Style) throws(Typesetting.Error) {
            self.item = item
            self.left = left
            self.right = right
            self.baseline = baseline
            self.style = style
            self.name = try style.name.text(item.name)
            self.tag = try style.tag.text(item.tag)
            self.typed = tag.glyphs.map { Picture.Plane.Path($0.path) }
        }
    }
}

extension Mockup.Checklist.Row {
    public var checkbox: Mockup.Checkbox {
        Mockup.Checkbox(at: Picture.Plane.Point<2>([left + style.box.half, baseline - style.rise]), style: style.box)
    }
}

extension Mockup.Checklist.Row: Swift.Equatable {}

extension Mockup.Checklist.Row: Swift.Hashable {}
