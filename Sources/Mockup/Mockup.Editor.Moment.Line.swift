extension Mockup.Editor.Moment {
    /// A line at an instant.
    public struct Line: Sendable, Hashable {
        /// How much of the line shows, 0 none, 1 all: it fades its number and its code alike.
        public var shown: Double

        /// The share of the line's glyphs that stand, 0 to 1: the most k of its n with k / n at most the share.
        public var typed: Double

        public init(shown: Double = 1, typed: Double = 1) {
            self.shown = shown
            self.typed = typed
        }
    }
}

extension Mockup.Editor.Moment.Line {
    /// Nothing of the line.
    public static let hidden = Self(shown: 0, typed: 0)

    /// The whole line.
    public static let resting = Self()
}
