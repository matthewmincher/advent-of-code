extension StringProtocol {
    /// Non-empty lines.
    public var lines: [SubSequence] {
        split(separator: "\n")
    }

    /// Blocks separated by a blank line, e.g. a grid followed by a list of moves.
    public var paragraphs: [String] {
        split(separator: "\n\n", omittingEmptySubsequences: true).map { String($0) }
    }

    /// Every integer in the string, including negatives: `"p=0,4 v=-3,3"` -> `[0, 4, -3, 3]`.
    public var ints: [Int] {
        String(self).matches(of: /-?\d+/).compactMap { Int($0.output) }
    }

    public func trimmingSuffix(while predicate: (Character) -> Bool) -> String {
        var s = String(self)
        while let last = s.last, predicate(last) { s.removeLast() }
        return s
    }
}
