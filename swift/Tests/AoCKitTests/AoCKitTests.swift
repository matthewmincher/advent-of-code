import AoCKit
import Testing

struct DirectionTests {
    @Test func turningFourTimesReturnsToStart() {
        for direction in Direction.allCases {
            #expect(direction.turnedRight.turnedRight.turnedRight.turnedRight == direction)
            #expect(direction.turnedLeft.turnedRight == direction)
        }
    }

    @Test func parsesArrowsAndLetters() {
        #expect(Direction("^") == .up)
        #expect(Direction("R") == .right)
        #expect(Direction("S") == .down)
        #expect(Direction("x") == nil)
    }
}

struct GridTests {
    enum Tile: Character { case wall = "#", open = ".", start = "S" }

    let text = """
        #.#
        .S.
        #.#
        """

    @Test func parsesIntoEnum() {
        let grid = Grid<Tile>(text)
        #expect(grid.width == 3 && grid.height == 3)
        #expect(grid.firstPoint(of: .start) == Point(x: 1, y: 1))
        #expect(grid.points(of: .wall).count == 4)
        #expect(grid.description == text)
    }

    @Test func safeSubscriptAndNeighbours() {
        let grid = Grid<Tile>(text)
        #expect(grid[safe: Point(x: -1, y: 0)] == nil)
        #expect(grid.neighbours(of: .zero).count == 2)
        #expect(grid.neighbours(of: .zero, diagonals: true).count == 3)
    }
}

struct ParsingTests {
    @Test func extractsSignedInts() {
        #expect("p=0,4 v=-3,3".ints == [0, 4, -3, 3])
    }

    @Test func splitsParagraphs() {
        #expect("a\nb\n\nc".paragraphs == ["a\nb", "c"])
    }
}
