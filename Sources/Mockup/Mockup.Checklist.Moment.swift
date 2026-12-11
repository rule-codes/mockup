public import Picture

extension Mockup.Checklist {
    @frozen public struct Moment: Sendable, Hashable {
        public var rows: [Row.Moment]

        public init(rows: [Row.Moment]) {
            self.rows = rows
        }
    }
}

extension Mockup.Checklist.Moment {
    public static let hidden = Self(rows: [])

    public static func resting(_ rows: Cardinal) -> Self {
        Self(rows: Swift.Array(repeating: .resting, count: Int(clamping: rows)))
    }
}
