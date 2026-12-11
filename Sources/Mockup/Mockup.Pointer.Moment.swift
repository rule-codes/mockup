extension Mockup.Pointer {
    @frozen public struct Moment: Sendable, Hashable {
        public var pressed: Double

        public var shown: Double

        public init(pressed: Double = 0, shown: Double = 1) {
            self.pressed = pressed
            self.shown = shown
        }
    }
}

extension Mockup.Pointer.Moment {
    public static let hidden = Self(shown: 0)

    public static let resting = Self()
}
