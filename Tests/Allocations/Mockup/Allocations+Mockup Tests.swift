#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Highlighting
    import Mockup
    import Picture
    import Testing

    extension Allocations {
        static let font = ISO.`14496`.`22`.FontFile(
            data: [],
            head: ISO.`14496`.`22`.HeadTable(unitsPerEm: 1000),
            hhea: ISO.`14496`.`22`.HheaTable(ascender: 800, descender: -200, lineGap: 100, advanceWidthMax: 600, numberOfHMetrics: 1),
            hmtx: ISO.`14496`.`22`.HmtxTable(
                hMetrics: [ISO.`14496`.`22`.LongHorMetric(advanceWidth: 600, leftSideBearing: 0)],
                leftSideBearings: [],
                numberOfHMetrics: 1
            ),
            maxp: ISO.`14496`.`22`.MaxpTable(numGlyphs: 1),
            cmap: ISO.`14496`.`22`.CmapTable(version: 0, encodingRecords: [], unicodeMapping: [:]),
            name: ISO.`14496`.`22`.NameTable(format: 0, nameRecords: [], strings: [:]),
            post: ISO.`14496`.`22`.PostTable(
                version: ISO.`14496`.`22`.Fixed(integer: 3, fraction: 0),
                italicAngle: 0,
                underlinePosition: -100,
                underlineThickness: 50,
                isFixedPitch: true
            ),
            loca: ISO.`14496`.`22`.LocaTable(offsets: [0, 0]),
            glyf: ISO.`14496`.`22`.GlyfTable(data: [], tableOffset: 0)
        )
        static let ink = Picture.Ink(font: font, size: 20, color: .black)
        static let plate = Picture.Plate(surface: .fill(.white), corners: .circular(5))
        static let tokens: [[Highlighting.Token]] = [
            [.init(text: "let", role: .keyword), .init(text: " a", role: .plain)],
            [.init(text: "a", role: .plain)],
        ]
        static let place = Picture.Plane.Point<2>([100, 50])
        static let style = Mockup.Editor.Style(
            ink: ink,
            palette: [:],
            faces: [:],
            leading: 30,
            gutter: .init(ink: ink, current: .black, gap: 12),
            band: .init(plate: plate, left: 60, right: 400, above: 20, below: 8),
            caret: .init(color: .black, width: 2, above: 18, below: 6, glow: nil)
        )

        static func editor() throws(Typesetting.Error) -> Mockup.Editor {
            try Mockup.Editor(tokens, at: place, style: style)
        }

        @Test
        func `Editor.init(_:at:style:) sets each token and number once`() {
            Self.record("Mockup.Editor.init(_:at:style:)", expected: 80) {
                do throws(Typesetting.Error) { Benchmark.consume(try Self.editor()) } catch {}
            }
        }

        @Test
        func `Editor.lengths builds the array it returns`() throws {
            let editor = try Self.editor()
            Self.record("Mockup.Editor.lengths", expected: 1) { Benchmark.consume(editor.lengths) }
        }

        @Test
        func `Picture.init(_: Editor) builds the elements it keeps`() throws {
            let editor = try Self.editor()
            let moment = Mockup.Editor.Moment([.resting, .resting], current: 1, caret: 1)
            Self.record("Picture.init(_: Mockup.Editor, at: Mockup.Editor.Moment)", expected: 35) { Benchmark.consume(Picture(editor, at: moment)) }
        }

        @Test
        func `Picture.init(_: Window) builds the elements it keeps`() throws {
            let window = try Mockup.Window(
                "a",
                in: Picture.Plane.Rectangle(llx: 10, lly: 10, urx: 410, ury: 310),
                style: .init(
                    title: Self.ink,
                    plate: Self.plate,
                    bar: 30,
                    rule: .white,
                    line: 2,
                    lights: .init(count: 3, radius: 5, inset: 20, step: 16, color: .black)
                )
            )
            Self.record("Picture.init(_: Mockup.Window, at: Mockup.Window.Moment)", expected: 25) { Benchmark.consume(Picture(window, at: .resting)) }
        }

        @Test
        func `Checklist.Moment.resting(_:) builds the rows it keeps`() {
            Self.record("Mockup.Checklist.Moment.resting(_:)", expected: 1) {
                Benchmark.consume(Mockup.Checklist.Moment.resting(3))
            }
        }

        @Test
        func `Editor.Moment.resting(_:) builds the lines it keeps`() {
            Self.record("Mockup.Editor.Moment.resting(_:)", expected: 1) {
                Benchmark.consume(Mockup.Editor.Moment.resting(3))
            }
        }
    }
#endif
