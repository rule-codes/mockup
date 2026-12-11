extension Mockup.Editor.Moment {
    @frozen public struct Line: Sendable, Hashable {
        public var shown: Double

        public var typed: Double

        public init(shown: Double = 1, typed: Double = 1) {
            self.shown = shown
            self.typed = typed
        }
    }
}

extension Mockup.Editor.Moment.Line {
    public static let hidden = Self(shown: 0, typed: 0)

    public static let resting = Self()
}
