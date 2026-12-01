public import Picture

extension Picture {
    /// A pointer at a moment: its shape filled and outlined with a round pen, scaled about its tip by
    /// `scale(at:)` and placed with its tip at `tip`, faded by `shown`.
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
