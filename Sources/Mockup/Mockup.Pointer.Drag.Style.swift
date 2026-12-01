extension Mockup.Pointer.Drag {
    /// A drag's look: how far below the straight line between its ends it sags halfway, y down, so a positive bow
    /// sags down the frame and a negative one rises.
    public struct Style: Sendable, Hashable {
        public var bow: Double

        public init(bow: Double) {
            self.bow = bow
        }
    }
}
