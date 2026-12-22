#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Mockup
    import Testing

    extension Allocations {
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
