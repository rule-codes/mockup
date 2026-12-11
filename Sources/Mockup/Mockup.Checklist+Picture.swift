public import Picture

extension Picture {
    public init(_ checklist: Mockup.Checklist, at moment: Mockup.Checklist.Moment) {
        self.init(zip(checklist.rows, moment.rows).map { row, state in .group(Picture.Group(Picture(row, at: state))) })
    }
}
