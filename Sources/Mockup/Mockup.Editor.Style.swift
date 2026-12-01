public import Highlighting
public import Picture

extension Mockup.Editor {
    /// An editor's look: the ink of its code and each role's colour and font, the distance between baselines,
    /// its gutter, the current line's band and the caret.
    public struct Style: Sendable {
        /// The code's font, size and tracking, and the colour of a role the palette does not name. Its advance at
        /// its size is every cell's width.
        public var ink: Picture.Ink

        /// Each role's colour.
        public var palette: [Highlighting.Role: Picture.Color]

        /// A role's font in place of the ink's, such as a heavier weight of it for keywords; it keeps the ink's
        /// size, and its glyphs stand in the cells the ink's advance makes.
        public var faces: [Highlighting.Role: ISO.`14496`.`22`.FontFile]

        /// The distance from one baseline to the next.
        public var leading: Double

        public var gutter: Gutter

        public var band: Band

        public var caret: Caret

        public init(
            ink: Picture.Ink,
            palette: [Highlighting.Role: Picture.Color],
            faces: [Highlighting.Role: ISO.`14496`.`22`.FontFile],
            leading: Double,
            gutter: Gutter,
            band: Band,
            caret: Caret
        ) {
            self.ink = ink
            self.palette = palette
            self.faces = faces
            self.leading = leading
            self.gutter = gutter
            self.band = band
            self.caret = caret
        }
    }
}

extension Mockup.Editor.Style {
    /// The ink a role is set in: the code's ink in the role's face and colour, each the ink's own where the
    /// style names none.
    public func ink(_ role: Highlighting.Role) -> Picture.Ink {
        var ink = ink
        ink.font = faces[role] ?? ink.font
        ink.color = palette[role] ?? ink.color
        return ink
    }
}
