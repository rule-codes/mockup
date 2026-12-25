public import Picture

extension Mockup.Editor.Style {
    @frozen public struct Gutter {
        public var ink: Picture.Ink

        public var current: Picture.Color

        public var gap: Double

        public init(ink: Picture.Ink, current: Picture.Color, gap: Double) {
            self.ink = ink
            self.current = current
            self.gap = gap
        }
    }
}

extension Mockup.Editor.Style.Gutter: Swift.Equatable {}

extension Mockup.Editor.Style.Gutter: Swift.Hashable {}
