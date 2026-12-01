extension Mockup.Pointer {
    /// A pointer at an instant: how far it is pressed and how far it has shown, each 0 to 1.
    public struct Moment: Sendable, Hashable {
        public var pressed: Double

        public var shown: Double

        public init(pressed: Double = 0, shown: Double = 1) {
            self.pressed = pressed
            self.shown = shown
        }
    }
}

extension Mockup.Pointer.Moment {
    /// Nothing of the pointer.
    public static let hidden = Self(shown: 0)

    /// The pointer shown and not pressed.
    public static let resting = Self()
}
