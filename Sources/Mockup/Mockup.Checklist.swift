public import Picture

extension Mockup {
    /// A checklist: rows of a box, a name and a tag, one row for each item, on its layout's pitch. Its words are
    /// set once, when the checklist is made. It is the list alone: what it stands on and any heading over it
    /// are the caller's, drawn from the other components (a `Picture.Plate`, a `Headline`, a `Caption`).
    public struct Checklist: Sendable {
        public let items: [Item]
        public let layout: Layout
        public let style: Row.Style
        /// The rows: each item between the layout's left and right, the first on the first baseline and each
        /// next one a pitch lower.
        public let rows: [Row]

        /// A checklist, its words set once: it fails as `Typesetting.Text` does for them in their inks.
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
