public import Picture

extension Mockup.Window {
    @frozen public struct Style {
        public var title: Picture.Ink

        public var plate: Picture.Plate

        public var bar: Double

        public var rule: Picture.Color

        public var line: Double

        public var lights: Lights

        public init(
            title: Picture.Ink,
            plate: Picture.Plate,
            bar: Double,
            rule: Picture.Color,
            line: Double,
            lights: Lights
        ) {
            self.title = title
            self.plate = plate
            self.bar = bar
            self.rule = rule
            self.line = line
            self.lights = lights
        }
    }
}

extension Mockup.Window.Style: Swift.Equatable {}
