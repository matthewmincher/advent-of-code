@testable import Solutions
import Testing

struct Year2026Day01Tests {
    typealias Puzzle = Year2026.Day01

    // Paste the example from the puzzle description.
    let example = """
        57
        57
        55
        57
        76
        78
        57
        45
        43
        78
        43
        76
        43
        78
        57
        45
        57
        76
        43
        43
        76
        """

    @Test func part1Example() {
        #expect(Puzzle(input: example).part1() == 186276)
    }

    @Test func part2Example() {
        #expect(Puzzle(input: example).part2() == 193050)
    }
}
