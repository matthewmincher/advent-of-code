import AoCKit

extension Year2022 {
    struct Day01: Day {
        let elves: [[Int]]

        init(input: String) {
            elves = input.paragraphs.map(\.ints)
        }

        func part1() -> Int {
            elves.map {
                $0.reduce(0, +)
            }.max()!
        }

        func part2() -> Int {
            elves.map {
                $0.reduce(0, +)
            }
            .sorted(by: >)
            .prefix(3)
            .reduce(0, +)
        }
    }
}
