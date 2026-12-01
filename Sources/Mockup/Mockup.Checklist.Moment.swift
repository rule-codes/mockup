public import Picture

extension Mockup.Checklist {
    /// A checklist at an instant: a moment for each row in order, a row without one hidden.
    public struct Moment: Sendable, Hashable {
        public var rows: [Row.Moment]

        public init(rows: [Row.Moment]) {
            self.rows = rows
        }
    }
}

extension Mockup.Checklist.Moment {
    /// Nothing of the checklist.
    public static let hidden = Self(rows: [])

    /// The checklist with some rows ticked, named and tagged.
    public static func resting(_ rows: Cardinal) -> Self {
        Self(rows: Swift.Array(repeating: .resting, count: Int(clamping: rows)))
    }
}
