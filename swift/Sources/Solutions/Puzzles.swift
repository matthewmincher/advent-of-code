import AoCKit

public enum Puzzles {
    public static let currentYear = 2026

    /// Registry used by the CLI. `./new-day.sh [year] <day>` adds entries here.
    public static func day(year: Int, day: Int) -> (any Day.Type)? {
        switch (year, day) {
        case (2026, 1): Year2026.Day01.self
        case (2022, 1): Year2022.Day01.self
        case (2026, 2): Year2026.Day02.self
        case (2026, 3): Year2026.Day03.self
        case (2026, 4): Year2026.Day04.self
        // new-day: insert above this line
        default: nil
        }
    }

    public static func available(in year: Int) -> [Int] {
        (1...25).filter { day(year: year, day: $0) != nil }
    }
}
