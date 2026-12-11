extension Mockup.Pointer.Drag {
    @frozen public struct Moment: Sendable, Hashable {
        public var along: Double

        public init(along: Double) {
            self.along = along
        }
    }
}

extension Mockup.Pointer.Drag.Moment {
    public static let start = Self(along: 0)

    public static let resting = Self(along: 1)
}
