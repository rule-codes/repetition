#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import Repetition
    import Testing

    extension Allocations {
        @Test
        func `Cardinal.Range.end(from:advance:)`() {
            Self.record("Cardinal.Range.end(from:advance:)", expected: 0) {
                Benchmark.consume(Result { () throws(Repetition<ClosedRange<Cardinal>, Void>.Error) in try ((2 as Cardinal)...3).end(from: 0) { $0 + 1 } })
            }
        }
    }
#endif
