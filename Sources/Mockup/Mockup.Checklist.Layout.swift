extension Mockup.Checklist {
    @frozen public struct Layout: Sendable, Hashable {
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
