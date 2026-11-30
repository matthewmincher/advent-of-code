/// A grid coordinate. `y` grows downwards, matching how puzzle input reads.
public struct Point: Hashable, Sendable, CustomStringConvertible {
    public var x: Int
    public var y: Int

    public init(x: Int, y: Int) {
        self.x = x
        self.y = y
    }

    public static let zero = Point(x: 0, y: 0)

    public static func + (lhs: Point, rhs: Point) -> Point { Point(x: lhs.x + rhs.x, y: lhs.y + rhs.y) }
    public static func - (lhs: Point, rhs: Point) -> Point { Point(x: lhs.x - rhs.x, y: lhs.y - rhs.y) }
    public static func * (lhs: Point, rhs: Int) -> Point { Point(x: lhs.x * rhs, y: lhs.y * rhs) }
    public static func += (lhs: inout Point, rhs: Point) { lhs = lhs + rhs }

    public func moved(_ direction: Direction, by steps: Int = 1) -> Point {
        self + direction.delta * steps
    }

    public func manhattanDistance(to other: Point) -> Int {
        abs(x - other.x) + abs(y - other.y)
    }

    /// Up, right, down, left.
    public var neighbours: [Point] {
        Direction.allCases.map { moved($0) }
    }

    /// The four orthogonal neighbours plus the four diagonals.
    public var neighboursWithDiagonals: [Point] {
        (-1...1).flatMap { dy in
            (-1...1).compactMap { dx in
                dx == 0 && dy == 0 ? nil : Point(x: x + dx, y: y + dy)
            }
        }
    }

    public var description: String { "(\(x), \(y))" }
}
