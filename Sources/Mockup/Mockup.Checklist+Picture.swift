public import Picture

extension Picture {
    /// A checklist at a moment: each row with a moment drawn at it, in order, each in a group of its own.
    public init(_ checklist: Mockup.Checklist, at moment: Mockup.Checklist.Moment) {
        self.init(zip(checklist.rows, moment.rows).map { row, state in .group(Picture.Group(Picture(row, at: state))) })
    }
}
