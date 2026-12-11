public import Picture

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
