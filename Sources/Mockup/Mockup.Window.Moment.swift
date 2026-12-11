extension Mockup.Window {
    @frozen public struct Moment: Sendable, Hashable {
        public var shown: Double

        public init(shown: Double) {
            self.shown = shown
        }
    }
}

extension Mockup.Window.Moment {
    public static let hidden = Self(shown: 0)

    public static let resting = Self(shown: 1)
}
