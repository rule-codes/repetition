public import Cardinal

extension Cardinal.Range {
    public func end<Position>(from start: Position, advance: (Position) -> Position?) throws(Repetition<Self, Void>.Error) -> Position {
        guard bounds != .empty else { throw .emptyBounds }
        var end = start
        var count = Cardinal.zero
        while continues(after: count), let next = advance(end) {
            end = next
            count = count.add.saturating(.one)
        }
        guard contains(count) else { throw .insufficient(actual: count) }
        return end
    }
}
