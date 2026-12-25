public import Picture

extension Mockup {
    @frozen public struct Window {
        public var frame: Picture.Plane.Rectangle
        public let title: Swift.String
        public let style: Style
        let text: Typesetting.Text

        public init(_ title: Swift.String, in frame: Picture.Plane.Rectangle, style: Style) throws(Typesetting.Error) {
            self.frame = frame
            self.title = title
            self.style = style
            self.text = try style.title.text(title)
        }
    }
}

extension Mockup.Window {
    public var body: Picture.Plane.Rectangle {
        let top = frame.lly.underlying + style.bar + style.line
        return Picture.Plane.Rectangle(llx: frame.llx, lly: .quantized(Swift.min(top, frame.ury.underlying)), urx: frame.urx, ury: frame.ury)
    }
}

extension Mockup.Window: Swift.Equatable {}

extension Mockup.Window: Swift.Hashable {}
