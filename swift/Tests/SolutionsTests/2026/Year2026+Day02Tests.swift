@testable import Solutions
import Testing

struct Year2026Day02Tests {
    typealias Puzzle = Year2026.Day02

    // Paste the example from the puzzle description.
    let example = """
        obbvb
        """
    
    let example2 = """
        rybryb
        """

    @Test func part1Example() {
        #expect(Puzzle(input: example).part1() == 16)
    }

    @Test func part2Example() {
        #expect(Puzzle(input: example2).part2() == 32)
    }
}
