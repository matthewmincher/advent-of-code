import AoCKit

//roygbv
enum Instruction: Character, CaseIterable
{
    case red = "r", orange = "o", yellow = "y", green = "g", blue = "b", violet = "v"
    
    private var offset: Int {
        Self.allCases.firstIndex(of: self)!
    }
    
    static subscript(position: Int) -> Self
    {
        return allCases[((position % allCases.count) + allCases.count) % allCases.count]
    }
    
    func nextIndex(of position: Int) -> Int {
        let currentPosition = ((position % Self.allCases.count) + Self.allCases.count) % Self.allCases.count
        
        return position + (offset - currentPosition + Self.allCases.count) % Self.allCases.count
    }
    
    public var furthest: [Self] {
        (0..<Self.allCases.count).map { Instruction[offset - $0] }
    }
}

struct Cursor {
    private(set) var position: Int
    
    var current: Instruction {
        Instruction[position]
    }
    
    init() {
        self.position = 0
    }
    
    mutating func move(to instruction: Instruction) -> Int {
        let delta = instruction.nextIndex(of: position + 1) - position
        position += delta
        
        return delta
    }
}

extension Year2026 {
    struct Day02: Day {
        let instructions: [Instruction]

        init(input: String) {
            instructions = input.lines.first!.map {
                Instruction(rawValue: $0)!
            }
        }
        
        private func rearrangedInstructions() -> [Instruction]
        {
            var available = Dictionary(instructions.map { ($0, 1) }, uniquingKeysWith: +)
            var currentPosition = Instruction.red
            var newInstructions: [Instruction] = []
            
            for _ in instructions {
                let nextInstruction = currentPosition.furthest.first {
                    available[$0, default: 0] > 0
                }!
                
                available[nextInstruction]! -= 1
                newInstructions.append(nextInstruction)
                currentPosition = nextInstruction
            }
            
            return newInstructions
        }

        func part1() -> Int {
            return distanceMoved(instructions: instructions)
        }

        func part2() -> Int {
            return distanceMoved(instructions: rearrangedInstructions())
        }
        
        private func distanceMoved(instructions: [Instruction]) -> Int {
            var cursor = Cursor()
            return instructions.reduce(into: 0) { partialResult, instruction in
                let distance = cursor.move(to: instruction)
                
                partialResult += distance
            }
        }
    }
}
