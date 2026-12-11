extension Mockup.Checklist.Row {
    @frozen public struct Moment: Sendable, Hashable {
        public var box: Mockup.Checkbox.Moment
        public var named: Double
        public var tagged: Double

        public init(box: Mockup.Checkbox.Moment, named: Double, tagged: Double = 0) {
            self.box = box
            self.named = named
            self.tagged = tagged
        }
    }
}

extension Mockup.Checklist.Row.Moment {
    public static let hidden = Self(box: .hidden, named: 0)

    public static let resting = Self(box: .ticked, named: 1, tagged: 1)
}
