@testable import Solutions
import Testing

struct Year2026Day03Tests {
    typealias Puzzle = Year2026.Day03

    // Paste the example from the puzzle description.
    let example = """
        #.#.#
        .....
        #.#.#
        .....
        #.#.#
        """

    @Test func part1Example() {
        #expect(Puzzle(input: example).part1() == 5)
    }

    @Test func part2Example() {
        #expect(Puzzle(input: example).part2() == 6)
    }
}
