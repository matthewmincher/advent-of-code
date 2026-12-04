@testable import Solutions
import Testing

struct Year2026Day04Tests {
    typealias Puzzle = Year2026.Day04

    // Paste the example from the puzzle description.
    let example = """
        rgbrgbrgbr
        ?rv
        o??v???y
        ??bg?v??
        ??b?????
        ???
        """
    
    let example2 = """
        rro??
        ?g
        ?g???
        ??r?????
        ??g?
        ??
        yy?v?o
        ???v
        b?g??
        ?y??v?or
        ????r?o
        ??
        ?????
        ?r??v?r
        """

    @Test func part1Example() {
        #expect(Puzzle(input: example).part1() == 16)
    }

    @Test func part2Example() {
        #expect(Puzzle(input: example2).part2() == 16)
    }
}
