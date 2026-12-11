extension Mockup.Spinner {
    @frozen public struct Moment: Sendable, Hashable {
        public var shown: Double
        public var turn: Double
        public var filled: Double
        public var flash: Double

        public init(shown: Double = 1, turn: Double = 0, filled: Double, flash: Double = 0) {
            self.shown = shown
            self.turn = turn
            self.filled = filled
            self.flash = flash
        }
    }
}

extension Mockup.Spinner.Moment {
    public static let hidden = Self(shown: 0, filled: 0)

    public static let resting = Self(filled: 1)
}
