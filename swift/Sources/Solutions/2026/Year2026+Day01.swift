import AoCKit

extension Year2026 {
    struct Day01: Day {
        let counts: [Int: Int]

        init(input: String) {
            let numbers = input.lines.map { Int($0)! }
            
            counts = numbers.reduce(into: [Int: Int](), {counts, number in counts[number, default: 0] += 1 })
        }

        func part1() -> Int {
            return counts.sorted{ $0.value > $1.value}.prefix(3).map(\.key).reduce(1, *)
        }

        func part2() -> Int {
            return counts.sorted{ $0.value < $1.value}.prefix(3).map(\.key).reduce(1, *)
        }
    }
}
