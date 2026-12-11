public import Picture

extension Mockup.Spinner.Style {
    @frozen public struct Arc: Sendable, Hashable {
        public var color: Picture.Color

        public var glow: Picture.Glow?

        public init(color: Picture.Color, glow: Picture.Glow?) {
            self.color = color
            self.glow = glow
        }
    }
}
