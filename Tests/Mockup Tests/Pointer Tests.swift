import Picture
import Testing

@testable import Mockup

@Suite struct `Pointer Tests` {
    static let style = Mockup.Pointer.Style(fill: .black, outline: .white, pen: 2, scale: 1.6, press: 0.15)
    static var pointer: Mockup.Pointer {
        get throws { try Mockup.Pointer(at: Picture.Plane.Point<2>([400, 300]), style: style) }
    }

    @Test func `a press shrinks the pointer by at most its share, about its tip`() throws {
        let pointer = try Self.pointer
        #expect(pointer.scale(at: .resting) == 1.6)
        #expect(pointer.scale(at: .init(pressed: 1)) == 1.6 * (1 - 0.15))
        #expect(pointer.scale(at: .init(pressed: 0.5)) == 1.6 * (1 - 0.15 * 0.5))
        #expect(pointer.scale(at: .init(pressed: 3)) == pointer.scale(at: .init(pressed: 1)))
        #expect(pointer.scale(at: .init(pressed: -1)) == pointer.scale(at: .resting))
        for pressed in [0.0, 0.4, 1.0] {
            guard case .group(let group) = Picture(pointer, at: .init(pressed: pressed)).elements.first else {
                Issue.record("a pointer is a placed group")
                return
            }
            let tip = group.transform.applied(to: Vector([0.0, 0.0]))
            #expect(tip[0] == 400 && tip[1] == 300)
            let tail = group.transform.applied(to: Vector([0.0, 34.0]))
            #expect(Swift.abs(tail[1] - (300 + 34 * pointer.scale(at: .init(pressed: pressed)))) < 1e-9)
        }
    }

    @Test func `a pointer is its shape filled and outlined with a round pen, faded as it shows`() throws {
        let pointer = try Self.pointer
        #expect(Picture(pointer, at: .hidden) == .empty)
        let whole = Picture(pointer, at: .resting)
        guard case .group(let group) = whole.elements.first else {
            Issue.record("a pointer is a placed group")
            return
        }
        #expect(
            group.content == [
                .fill(try Mockup.Pointer.arrow, .solid(.black)),
                .stroke(try Mockup.Pointer.arrow, .solid(.white), width: 2, join: .round, cap: .round),
            ]
        )
        #expect(Picture(pointer, at: .init(shown: 0.25)) == [.layer(Picture.Layer(whole, opacity: 0.25))])
    }

    @Test func `a drag goes from its start to its end, sagging by its bow most halfway`() throws {
        let drag = Mockup.Pointer.Drag(
            from: Picture.Plane.Point<2>([100, 200]),
            to: Picture.Plane.Point<2>([500, 100]),
            style: .init(bow: 120)
        )
        let start = drag.place(at: .start)
        #expect(start[0] == 100 && start[1] == 200)
        let end = drag.place(at: .resting)
        #expect(end[0] == 500 && Swift.abs(end[1] - 100) < 1e-9)
        let half = drag.place(at: .init(along: 0.5))
        #expect(half[0] == 300 && Swift.abs(half[1] - (150 + 120)) < 1e-9)
        let quarter = drag.place(at: .init(along: 0.25))
        #expect(quarter[0] == 200 && Swift.abs(quarter[1] - (175 + 120 * 0.5.squareRoot())) < 1e-9)
        let flat = Mockup.Pointer.Drag(from: drag.from, to: drag.to, style: .init(bow: 0))
        let straight = flat.place(at: .init(along: 0.5))
        #expect(straight[0] == 300 && straight[1] == 150)
    }
}
