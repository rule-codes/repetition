import Cardinal
import Repetition
import Testing

@Suite struct `End Tests` {
    @Test func `stops at the upper limit and does not call advance again`() throws {
        var calls = 0
        let end = try (Cardinal(2)...Cardinal(3)).end(from: 0) { position in
            calls += 1
            return position + 1
        }
        #expect(end == 3)
        #expect(calls == 3)
    }

    @Test func `stops at the first nil and does not call advance again`() throws {
        var calls = 0
        let end = try (Cardinal.zero...).end(from: 0) { position in
            calls += 1
            return position < 4 ? position + 1 : nil
        }
        #expect(end == 4)
        #expect(calls == 5)
    }

    @Test func `counts every non-nil step, also one that stays in place`() throws {
        var calls = 0
        let end = try (Cardinal(3)...Cardinal(3)).end(from: 7) { position in
            calls += 1
            return position
        }
        #expect(end == 7)
        #expect(calls == 3)
    }

    @Test func `an empty range fails before advance is called`() {
        var calls = 0
        #expect(throws: Repetition<Swift.Range<Cardinal>, Void>.Error.emptyBounds) {
            try (Cardinal(2)..<Cardinal(2)).end(from: 0) { position in
                calls += 1
                return position + 1
            }
        }
        #expect(calls == 0)
    }

    @Test func `running out of steps fails with the count reached`() {
        #expect(throws: Repetition<ClosedRange<Cardinal>, Void>.Error.insufficient(actual: Cardinal(2))) {
            try (Cardinal(3)...Cardinal(5)).end(from: 0) { position in position < 2 ? position + 1 : nil }
        }
    }

    @Test func `zero repetitions succeed when the range holds zero and return the start`() throws {
        let end = try (Cardinal.zero...Cardinal(4)).end(from: 9) { _ in nil }
        #expect(end == 9)
    }
}
