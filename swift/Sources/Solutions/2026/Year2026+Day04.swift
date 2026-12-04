import AoCKit

extension Year2026 {
    struct Day04: Day {
        let lines: [[Character]]

        init(input: String) {
            lines = input.lines.map {
                Array($0)
            }
        }

        func part1() -> Int {
            return lines.map { instructions in
                for i in 1..<instructions.count {
                    let sequenceFits = (0..<i).allSatisfy{ column in
                        var last: Character? = nil
                        
                        for j in stride(from: column, to: instructions.count, by: i) where instructions[j] != "?" {
                            if let c = last, c != instructions[j] {
                                return false
                            }
                            
                            last = instructions[j]
                        }
                        
                        return true
                    }
                    
                    
                    if (sequenceFits) {
                        return i
                    }
                }
                
                return instructions.count
            }.reduce(0, +)
        }

        func part2() -> Int {
            let instructions: [Character] = Array(lines.joined())
            
            for i in 1..<instructions.count {
                let sequenceFits = (0..<i).allSatisfy{ column in
                    var last: Character? = nil
                    
                    for j in stride(from: column, to: instructions.count, by: i) where instructions[j] != "?" {
                        if let c = last, c != instructions[j] {
                            return false
                        }
                        
                        last = instructions[j]
                    }
                    
                    return true
                }
                
                
                if (sequenceFits) {
                    return i
                }
            }
            
            return instructions.count
        }
    }
}
