import Highlighting
public import Picture
import Standard_Library_Extensions
import Titling

extension Picture {
    public init(_ checkbox: Mockup.Checkbox, at moment: Mockup.Checkbox.Moment) {
        let style = checkbox.style
        let center = checkbox.place
        func square(_ half: Double, radius: Double) -> Picture.Plane.Path {
            Picture.Plane.Path(
                Picture.Plane.Rectangle(llx: .quantized(center[0] - half), lly: .quantized(center[1] - half), urx: .quantized(center[0] + half), ury: .quantized(center[1] + half)),
                radius: .quantized(radius)
            )
        }
        var elements: [Picture.Element] = []
        if moment.box > 0 {
            let grown = style.half * Swift.min(moment.box, style.overshoot)
            elements.append(.stroke(square(grown, radius: style.radius * Swift.min(moment.box, 1)), .solid(style.edge), width: style.pen, join: .round, cap: .round))
        }
        if moment.filled > 0 {
            let filled: Picture = [.fill(square(Swift.max(style.half * moment.filled, style.least), radius: style.radius), .solid(style.fill))]
            let glowing = style.glow.map { $0.applied(to: filled, strength: $0.strength(flash: moment.flash)) } ?? filled
            elements.append(contentsOf: glowing.elements)
        }
        let tick = style.tick.map { Picture.Plane.Point<2>([center[0] + $0[0], center[1] + $0[1]]) }
        if moment.stroke > 0, let path = Picture.Plane.Path.polyline(vertices: tick) {
            elements.append(.stroke(path.trimmed(to: .init(Swift.min(moment.stroke, 1))), .solid(style.mark), width: style.weight, join: .round, cap: .round))
        }
        self.init(elements)
    }
}

extension Picture {
    public init(_ checklist: Mockup.Checklist, at moment: Mockup.Checklist.Moment) {
        self.init(zip(checklist.rows, moment.rows).map { row, state in .group(Picture.Group(Picture(row, at: state))) })
    }
}

extension Picture {
    public init(_ row: Mockup.Checklist.Row, at moment: Mockup.Checklist.Row.Moment) {
        guard moment.box.box > 0 else {
            self = .empty
            return
        }
        let style = row.style
        let box = row.checkbox
        var elements = Picture(box, at: moment.box).elements
        if moment.named > 0 {
            let point = Picture.Plane.Point<2>([box.place[0] + style.gap - (1 - moment.named) * style.slide, row.baseline])
            elements.append(row.name.placed(.init(.solid(style.name.color.faded(by: Float(moment.named.clamped(to: 0...1))))), at: point))
        }
        let typed = Int(bitPattern: Titling.standing(moment.tagged, of: Cardinal(UInt(row.typed.count))))
        if typed > 0 {
            let path = Picture.Plane.Path(subpaths: row.typed.prefix(typed).flatMap(\.subpaths))
            let move = Picture.Transform.translation(x: row.right - row.tag.width, y: row.baseline + style.drop)
            elements.append(.group(Picture.Group([.fill(path, .solid(style.tag.color))], transform: move)))
        }
        self.init(elements)
    }
}

extension Picture {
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

extension Picture {
    public init(_ pointer: Mockup.Pointer, at moment: Mockup.Pointer.Moment) {
        guard moment.shown > 0 else {
            self = .empty
            return
        }
        let style = pointer.style
        let drawn: Picture = [
            .fill(pointer.shape, .solid(style.fill)),
            .stroke(pointer.shape, .solid(style.outline), width: style.pen, join: .round, cap: .round),
        ]
        let place = Picture.Transform(placing: Picture.Plane.Point<2>([0, 0]), at: pointer.tip, scale: pointer.scale(at: moment))
        let placed: Picture = [.group(Picture.Group(drawn, transform: place))]
        self = moment.shown < 1 ? [.layer(Picture.Layer(placed, opacity: Float(moment.shown)))] : placed
    }
}

extension Picture {
    public init(_ spinner: Mockup.Spinner, at moment: Mockup.Spinner.Moment) {
        guard moment.shown > 0, spinner.radius > 0 else {
            self = .empty
            return
        }
        let style = spinner.style
        var content: Picture = []
        if style.track.color.alpha > 0 {
            let ring = Mockup.circle(at: spinner.place, radius: spinner.radius)
            let track: Picture = [.stroke(ring, .solid(style.track.color), width: style.pen, join: .round, cap: .round)]
            let glowing = style.track.glow.map { $0.applied(to: track, strength: $0.strength(flash: moment.flash), sparing: spinner.spared) } ?? track
            content.elements.append(contentsOf: glowing.elements)
        }
        if let arc = spinner.arc(at: moment) {
            let lit: Picture = [.stroke(arc, .solid(style.arc.color), width: style.pen, join: .round, cap: .round)]
            let glowing = style.arc.glow.map { $0.applied(to: lit, strength: $0.strength(flash: moment.flash), sparing: spinner.spared) } ?? lit
            content.elements.append(contentsOf: glowing.elements)
        }
        self = moment.shown < 1 ? [.layer(Picture.Layer(content, opacity: Float(moment.shown)))] : content
    }
}

extension Picture {
    public init(_ window: Mockup.Window, at moment: Mockup.Window.Moment) {
        guard moment.shown > 0 else {
            self = .empty
            return
        }
        let style = window.style
        let frame = window.frame
        let (left, top, right) = (frame.llx.underlying, frame.lly.underlying, frame.urx.underlying)
        let bar = top + style.bar
        let rule = Picture.Plane.Path(Picture.Plane.Rectangle(llx: .quantized(left), lly: .quantized(bar), urx: .quantized(right), ury: .quantized(bar + style.line)))
        let middle = top + style.bar / 2
        let lights = (0..<Int(clamping: style.lights.count)).map { place in
            let center = Picture.Plane.Point<2>([left + style.lights.inset + Double(place) * style.lights.step, middle])
            return Picture.Element.fill(Mockup.circle(at: center, radius: style.lights.radius), .solid(style.lights.color))
        }
        let title = window.text
        let content = Picture(
            style.plate.elements(frame)
                + [.fill(rule, .solid(style.rule))]
                + lights
                + [title.placed(.init(.solid(style.title.color)), at: Picture.Plane.Point<2>([(left + right) / 2, middle]), anchor: .center, level: .cap(0.5))]
        )
        self = moment.shown < 1 ? [.layer(Picture.Layer(content, opacity: Float(moment.shown)))] : content
    }
}
