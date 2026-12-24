public import Highlighting
public import Picture

extension Mockup.Editor {
    @frozen public struct Style {
        public var ink: Picture.Ink

        public var palette: [Highlighting.Role: Picture.Color]

        public var faces: [Highlighting.Role: ISO.`14496`.`22`.FontFile]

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
    public func ink(_ role: Highlighting.Role) -> Picture.Ink {
        var ink = ink
        ink.font = faces[role] ?? ink.font
        ink.color = palette[role] ?? ink.color
        return ink
    }
}

extension Mockup.Editor.Style: Swift.Equatable {}
