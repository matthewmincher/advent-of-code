import AoCKit
import Foundation
import Solutions

// Accepts `<day> [part]` for the current year, or `<year> <day> [part]`.
var arguments = CommandLine.arguments.dropFirst().compactMap { Int($0) }
let year = (arguments.first ?? 0) >= 2015 ? arguments.removeFirst() : Puzzles.currentYear

guard let dayNumber = arguments.first, let dayType = Puzzles.day(year: year, day: dayNumber) else {
    let available = Puzzles.available(in: year).map(String.init).joined(separator: ", ")
    print("""
        Usage: swift run -c release aoc [year] <day> [part]
        Available days in \(year): \(available.isEmpty ? "none" : available)
        """)
    exit(1)
}
let part = arguments.dropFirst().first

#if DEBUG
print("Debug build, so this will be slow. Use `swift run -c release aoc ...` for real runs.\n")
#endif

let input: String
do {
    input = try Input.load(year: year, day: dayNumber)
} catch {
    print(error)
    exit(1)
}

func timed<T>(_ body: () -> T) -> (T, String) {
    var result: T?
    let duration = ContinuousClock().measure { result = body() }
    let ms = Double(duration.components.seconds) * 1_000 + Double(duration.components.attoseconds) / 1e15
    return (result!, ms < 1_000 ? String(format: "%.2f ms", ms) : String(format: "%.2f s", ms / 1_000))
}

let header = "\(year) Day \(dayNumber.padded)"
let (day, parseTime) = timed { dayType.init(input: input) }
print("\(header) parse: \(parseTime)")

if part == nil || part == 1 {
    let (answer, time) = timed { day.part1().description }
    print("\(header) part 1: \(answer)  (\(time))")
}
if part == nil || part == 2 {
    let (answer, time) = timed { day.part2().description }
    print("\(header) part 2: \(answer)  (\(time))")
}
