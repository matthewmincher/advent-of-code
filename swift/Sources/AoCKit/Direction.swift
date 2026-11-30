public enum Direction: CaseIterable, Hashable, Sendable {
    case up, right, down, left

    /// Parses the common spellings: `^>v<`, `URDL`, `NESW`.
    public init?(_ character: Character) {
        switch character {
        case "^", "U", "N": self = .up
        case ">", "R", "E": self = .right
        case "v", "D", "S": self = .down
        case "<", "L", "W": self = .left
        default: return nil
        }
    }

    public var delta: Point {
        switch self {
        case .up: Point(x: 0, y: -1)
        case .right: Point(x: 1, y: 0)
        case .down: Point(x: 0, y: 1)
        case .left: Point(x: -1, y: 0)
        }
    }

    public var turnedRight: Direction {
        switch self {
        case .up: .right
        case .right: .down
        case .down: .left
        case .left: .up
        }
    }

    public var turnedLeft: Direction { turnedRight.opposite }

    public var opposite: Direction { turnedRight.turnedRight }

    public var isVertical: Bool { self == .up || self == .down }
}
