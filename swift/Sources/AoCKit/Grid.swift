/// A rectangular grid of cells, indexed by `Point` with `y` growing downwards.
///
/// Pair it with an enum for the cell type:
///
///     enum Tile: Character { case wall = "#", open = ".", start = "S" }
///     let grid = Grid<Tile>(input)
///     let start = grid.firstPoint(of: .start)!
public struct Grid<Cell> {
    public private(set) var rows: [[Cell]]

    public var width: Int { rows.first?.count ?? 0 }
    public var height: Int { rows.count }

    public init(rows: [[Cell]]) {
        precondition(Set(rows.map(\.count)).count <= 1, "Grid rows must all be the same width")
        self.rows = rows
    }

    /// Builds a grid from text, one line per row. Crashes with the offending
    /// character and position if `cell` returns nil, so a parsing gap shows up straight away.
    public init(_ input: some StringProtocol, cell: (Character) -> Cell?) {
        self.init(rows: input.lines.enumerated().map { y, line in
            line.enumerated().map { x, character in
                guard let value = cell(character) else {
                    preconditionFailure("Unrecognised character '\(character)' at \(Point(x: x, y: y))")
                }
                return value
            }
        })
    }

    public init(width: Int, height: Int, repeating value: Cell) {
        self.init(rows: Array(repeating: Array(repeating: value, count: width), count: height))
    }

    public func contains(_ point: Point) -> Bool {
        (0..<width).contains(point.x) && (0..<height).contains(point.y)
    }

    /// Crashes if `point` is outside the grid. Use `grid[safe:]` when stepping off the edge is expected.
    public subscript(_ point: Point) -> Cell {
        get { rows[point.y][point.x] }
        set { rows[point.y][point.x] = newValue }
    }

    /// `nil` when `point` is outside the grid.
    public subscript(safe point: Point) -> Cell? {
        contains(point) ? rows[point.y][point.x] : nil
    }

    /// Every point, row by row.
    public var points: [Point] {
        (0..<height).flatMap { y in (0..<width).map { x in Point(x: x, y: y) } }
    }

    public func points(where predicate: (Cell) -> Bool) -> [Point] {
        points.filter { predicate(self[$0]) }
    }

    public func firstPoint(where predicate: (Cell) -> Bool) -> Point? {
        points.first { predicate(self[$0]) }
    }

    /// In-bounds neighbours of `point`.
    public func neighbours(of point: Point, diagonals: Bool = false) -> [Point] {
        (diagonals ? point.neighboursWithDiagonals : point.neighbours).filter(contains)
    }

    public func map<T>(_ transform: (Cell) -> T) -> Grid<T> {
        Grid<T>(rows: rows.map { $0.map(transform) })
    }
}

extension Grid where Cell: Equatable {
    public func firstPoint(of cell: Cell) -> Point? { firstPoint { $0 == cell } }
    public func points(of cell: Cell) -> [Point] { points { $0 == cell } }
}

extension Grid: Equatable where Cell: Equatable {}
extension Grid: Hashable where Cell: Hashable {}
extension Grid: Sendable where Cell: Sendable {}

extension Grid where Cell == Character {
    public init(_ input: some StringProtocol) { self.init(input) { $0 } }
}

extension Grid where Cell: RawRepresentable, Cell.RawValue == Character {
    /// Parses straight into a `Character`-backed enum.
    public init(_ input: some StringProtocol) { self.init(input, cell: Cell.init(rawValue:)) }
}

extension Grid: CustomStringConvertible where Cell: RawRepresentable, Cell.RawValue == Character {
    /// Prints the grid back out in puzzle notation, handy for debugging.
    public var description: String {
        rows.map { String($0.map(\.rawValue)) }.joined(separator: "\n")
    }
}
