extension Mockup.Spinner {
    @frozen public struct Style: Hashable {
        public var pen: Double

        public var track: Track

        public var arc: Arc

        public init(pen: Double, track: Track, arc: Arc) {
            self.pen = pen
            self.track = track
            self.arc = arc
        }
    }
}
