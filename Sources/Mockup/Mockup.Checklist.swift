public import Picture

extension Mockup {
    @frozen public struct Checklist {
        public let items: [Item]
        public let layout: Layout
        public let style: Row.Style
        public let rows: [Row]

        public init(_ items: [Item], layout: Layout, style: Row.Style) throws(Typesetting.Error) {
            self.items = items
            self.layout = layout
            self.style = style
            var rows: [Row] = []
            for (place, item) in items.enumerated() {
                rows.append(try Row(item, left: layout.left, right: layout.right, baseline: layout.first + Double(place) * layout.pitch, style: style))
            }
            self.rows = rows
        }
    }
}

extension Mockup.Checklist: Swift.Equatable {}

extension Mockup.Checklist: Swift.Hashable {}
