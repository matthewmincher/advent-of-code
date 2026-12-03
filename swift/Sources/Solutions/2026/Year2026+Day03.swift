import AoCKit

extension Year2026 {
    struct Day03: Day {
        let rows: [[Character]]

        init(input: String) {
            rows = input.lines.map(Array.init)
        }

        func part1() -> Int {
            var points: [Point] = []
            
            for (y, row) in rows.enumerated() {
                for (x, character) in row.enumerated() where character == "#" {
                    points.append(Point(x: x, y: y))
                }
            }
            
            let lookup = Set(points)
            var count = 0
            
            for point in points {
                for other in points where other != point {
                    let dx = other.x - point.x
                    let dy = other.y - point.y
                    
                    guard dy == 0, dx > 0 else {
                        continue
                    }
                    
                    if lookup.contains(Point(x: other.x - dy, y: other.y + dx)),
                       lookup.contains(Point(x: point.x - dy, y: point.y + dx)) {
                        count += 1
                    }
                }
            }
            
            return count
        }

        func part2() -> Int {
            var points: [Point] = []
            
            for (y, row) in rows.enumerated() {
                for (x, character) in row.enumerated() where character == "#" {
                    points.append(Point(x: x, y: y))
                }
            }
            
            let lookup = Set(points)
            var count = 0
            
            for point in points {
                for other in points where other != point {
                    let dx = other.x - point.x
                    let dy = other.y - point.y
                    
                    if lookup.contains(Point(x: other.x - dy, y: other.y + dx)),
                       lookup.contains(Point(x: point.x - dy, y: point.y + dx)) {
                        count += 1
                    }
                }
            }
            
            return count / 4
        }
    }
}
