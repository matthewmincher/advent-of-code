/// A single day's puzzle. Parse once in `init`, then answer both parts.
///
/// Answers default to `Int`; a day whose answer is text can declare
/// `func part1() -> String` and the associated type is inferred.
public protocol Day {
    associatedtype Part1Answer: CustomStringConvertible = Int
    associatedtype Part2Answer: CustomStringConvertible = Int

    init(input: String)
    func part1() -> Part1Answer
    func part2() -> Part2Answer
}
