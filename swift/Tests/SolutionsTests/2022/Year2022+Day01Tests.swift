@testable import Solutions
import Testing

struct Year2022Day01Tests {
    typealias Puzzle = Year2022.Day01

    // Paste the example from the puzzle description.
    let example = """
        1000
        2000
        3000

        4000

        5000
        6000

        7000
        8000
        9000

        10000
        """

    @Test func part1Example() {
        #expect(Puzzle(input: example).part1() == 24000)
    }

    @Test func part2Example() {
        #expect(Puzzle(input: example).part2() == 45000)
    }
}
