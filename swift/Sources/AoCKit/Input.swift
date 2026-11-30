import Foundation

public enum Input {
    /// The `swift/` package root, resolved from this source file's location.
    public static let packageRoot: URL = URL(filePath: #filePath)
        .deletingLastPathComponent()  // AoCKit/
        .deletingLastPathComponent()  // Sources/
        .deletingLastPathComponent()  // swift/

    public static func url(year: Int, day: Int) -> URL {
        packageRoot.appending(path: "Inputs/\(year)/day\(day.padded).txt")
    }

    /// Reads `Inputs/<year>/dayNN.txt`, dropping the trailing newline.
    public static func load(year: Int, day: Int) throws -> String {
        let url = url(year: year, day: day)
        guard let text = try? String(contentsOf: url, encoding: .utf8), !text.isEmpty else {
            throw InputError.missing(url.path(percentEncoded: false))
        }
        return text.trimmingSuffix(while: \.isNewline)
    }

    public enum InputError: Error, CustomStringConvertible {
        case missing(String)

        public var description: String {
            switch self {
            case .missing(let path): "No input found. Paste your puzzle input into \(path)"
            }
        }
    }
}

extension Int {
    /// `7` -> `"07"`
    public var padded: String { self < 10 ? "0\(self)" : "\(self)" }
}
