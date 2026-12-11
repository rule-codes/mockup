extension Mockup.Checklist {
    @frozen public struct Item: Sendable, Hashable {
        public var name: Swift.String
        public var tag: Swift.String

        public init(_ name: Swift.String, tag: Swift.String = "") {
            self.name = name
            self.tag = tag
        }
    }
}
