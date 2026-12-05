import Highlighting
public import Picture
import Titling

extension Picture {
    /// An editor at a moment: the current line's band, then each line that has a moment, its number right of
    /// the gutter's gap and its standing glyphs token by token in their roles' inks, faded by how much of it
    /// shows, then the caret, the whole faded by how much of the editor shows.
    public init(_ editor: Mockup.Editor, at moment: Mockup.Editor.Moment) {
        guard moment.shown > 0 else {
            self = .empty
            return
        }
        let style = editor.style
        var content: [Picture.Element] = []
        let current = moment.current.map { Int(clamping: $0) }.flatMap { editor.lines.indices.contains($0) ? $0 : nil }
        if let current {
            let band = style.band
            let baseline = editor.place[1] + Double(current) * style.leading
            let rectangle = Picture.Plane.Rectangle(
                llx: .quantized(editor.place[0] - band.left),
                lly: .quantized(baseline - band.above),
                urx: .quantized(editor.place[0] + band.right),
                ury: .quantized(baseline + band.below)
            )
            content.append(contentsOf: band.plate.elements(rectangle))
        }
        var standing: [Int] = []
        for (index, (rows, state)) in zip(editor.settings, moment.lines).enumerated() {
            let length = rows.last.map { $0.start + $0.paths.count } ?? 0
            let count = Titling.standing(state.typed, of: Cardinal(UInt(length)))
            standing.append(Int(bitPattern: count))
            guard state.shown > 0 else { continue }
            let baseline = editor.place[1] + Double(index) * style.leading
            var line: [Picture.Element] = []
            let number = index == current ? style.gutter.current : style.gutter.ink.color
            let right = Picture.Plane.Point<2>([editor.place[0] - style.gutter.gap, baseline])
            line.append(editor.numbers[index].placed(.init(.solid(number)), at: right, anchor: .trailing))
            for (token, row) in zip(editor.lines[index], rows) where row.standing(count) > 0 {
                let color = style.ink(token.role).color
                let x = editor.place[0] + Double(row.start) * editor.advance
                let fill: Picture.Element = .fill(row.path(standing: row.standing(count)), .solid(color))
                line.append(.group(Picture.Group([fill], transform: .translation(x: x, y: baseline))))
            }
            line = state.shown < 1 ? [.layer(Picture.Layer(Picture(line), opacity: Float(state.shown)))] : line
            content.append(contentsOf: line)
        }
        if let current, moment.caret > 0 {
            let caret = style.caret
            let column = moment.column.map { Int(clamping: $0) } ?? (current < standing.count ? standing[current] : 0)
            let left = editor.place[0] + Double(column) * editor.advance
            let baseline = editor.place[1] + Double(current) * style.leading
            let body = Picture.Plane.Rectangle(
                llx: .quantized(left - caret.width / 2),
                lly: .quantized(baseline - caret.above),
                urx: .quantized(left + caret.width / 2),
                ury: .quantized(baseline + caret.below)
            )
            let bar: Picture = [.fill(Picture.Corners.capsule.path(body), .solid(caret.color.faded(by: Float(Swift.min(moment.caret, 1)))))]
            content.append(contentsOf: (caret.glow.map { $0.applied(to: bar) } ?? bar).elements)
        }
        let picture = Picture(content)
        self = moment.shown < 1 ? [.layer(Picture.Layer(picture, opacity: Float(moment.shown)))] : picture
    }
}
