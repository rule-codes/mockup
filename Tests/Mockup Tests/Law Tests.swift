import Picture
import Testing

@testable import Mockup

/// Laws the README states of the components that no other test held.
@Suite struct `Law Tests` {
    typealias Tests = `Graphics Tests`

    /// Every shape anywhere in a picture, inside groups and layers.
    static func shapes(_ picture: Picture) -> [Picture.Shape] {
        picture.elements.flatMap { element -> [Picture.Shape] in
            switch element {
            case .shape(let shape): [shape]
            case .group(let group): shapes(group.content)
            case .layer(let layer): shapes(layer.content)
            default: []
            }
        }
    }

    @Test func `a box's fill grows from its middle but never under its least half`() throws {
        let style = Tests.box()
        let checkbox = Mockup.Checkbox(at: Picture.Plane.Point<2>([50, 50]), style: style)
        for (filled, half) in [(0.005, 0.1), (0.01, 0.12), (0.5, 6.0), (1, 12.0)] {
            let picture = Picture(checkbox, at: .init(box: 1, filled: filled))
            let fill = try #require(Self.shapes(picture).first { $0.fill == .init(.solid(style.fill)) })
            let box = try #require(fill.path.boundingBox)
            #expect(Swift.abs((box.urx.underlying - box.llx.underlying) / 2 - half) < 1e-9, "\(filled)")
        }
    }
}
