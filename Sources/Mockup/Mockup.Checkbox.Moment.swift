extension Mockup.Checkbox {
    @frozen public struct Moment: Sendable, Hashable {
        public var box: Double
        public var filled: Double
        public var stroke: Double
        public var flash: Double

        public init(box: Double, filled: Double = 0, stroke: Double = 0, flash: Double = 0) {
            self.box = box
            self.filled = filled
            self.stroke = stroke
            self.flash = flash
        }
    }
}

extension Mockup.Checkbox.Moment {
    public static let hidden = Self(box: 0)

    public static let resting = Self(box: 1)

    public static let ticked = Self(box: 1, filled: 1, stroke: 1)
}
