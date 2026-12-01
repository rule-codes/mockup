extension Mockup.Checklist {
    /// Where a checklist stands: the left edge its boxes start from, the right edge its tags end at, the first
    /// row's baseline, and the pitch from one row to the next.
    public struct Layout: Sendable, Hashable {
        public var left: Double
        public var right: Double
        public var first: Double
        public var pitch: Double

        public init(left: Double, right: Double, first: Double, pitch: Double) {
            self.left = left
            self.right = right
            self.first = first
            self.pitch = pitch
        }
    }
}
