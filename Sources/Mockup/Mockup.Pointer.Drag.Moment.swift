extension Mockup.Pointer.Drag {
    /// A drag at an instant: the share of the way the thing has gone, 0 at the start and 1 at the end.
    public struct Moment: Sendable, Hashable {
        public var along: Double

        public init(along: Double) {
            self.along = along
        }
    }
}

extension Mockup.Pointer.Drag.Moment {
    /// The thing where the drag starts.
    public static let start = Self(along: 0)

    /// The thing where the drag leaves it, at its end.
    public static let resting = Self(along: 1)
}
