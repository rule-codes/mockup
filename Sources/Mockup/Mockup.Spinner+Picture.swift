public import Picture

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
