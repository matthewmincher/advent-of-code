// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "AdventOfCode",
    platforms: [.macOS(.v15)],
    products: [
        .executable(name: "aoc", targets: ["aoc"]),
    ],
    targets: [
        // Shared helpers: Point, Direction, Grid, input loading, parsing.
        .target(name: "AoCKit"),

        // Every year's solutions, one folder per year: Sources/Solutions/2026/Day01.swift
        .target(name: "Solutions", dependencies: ["AoCKit"]),

        // CLI runner: `swift run -c release aoc [year] <day> [part]`
        .executableTarget(name: "aoc", dependencies: ["AoCKit", "Solutions"]),

        .testTarget(name: "AoCKitTests", dependencies: ["AoCKit"]),
        .testTarget(name: "SolutionsTests", dependencies: ["AoCKit", "Solutions"]),
    ]
)
