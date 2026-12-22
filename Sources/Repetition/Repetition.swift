public struct Repetition<Bounds, Operation: ~Copyable>: ~Copyable {
    public let bounds: Bounds
    public let operation: Operation

    public init(_ bounds: Bounds, operation: consuming Operation) {
        self.bounds = bounds
        self.operation = operation
    }
}

extension Repetition: Copyable where Operation: Copyable {}

extension Repetition: Swift.Sendable where Bounds: Swift.Sendable, Operation: Swift.Sendable {}
extension Repetition: Swift.Equatable where Bounds: Swift.Equatable, Operation: Swift.Equatable {}
extension Repetition: Swift.Hashable where Bounds: Swift.Hashable, Operation: Swift.Hashable {}
