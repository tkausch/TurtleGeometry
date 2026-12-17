// swift-tools-version:6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "TurtleGeometry",
    platforms: [
        .macOS(.v10_15),
        .iOS(.v13),
        .watchOS(.v6),
        .tvOS(.v13)
    ],
    products: [
        .library(
            name: "TurtleGeometry",
            targets: ["TurtleGeometry"]),
    ],
    targets: [
        .target(
            name: "TurtleGeometry"),
        .target(
            name: "TurtleSamplesKit",
            dependencies: ["TurtleGeometry"]),
        .executableTarget(
            name: "TurtleSamples",
            dependencies: ["TurtleSamplesKit"]),
        .testTarget(
            name: "TurtleGeometryTests",
            dependencies: ["TurtleGeometry"]),
        .testTarget(
            name: "TurtleSamplesTests",
            dependencies: ["TurtleSamplesKit", "TurtleGeometry"]),
    ],
    swiftLanguageModes: [.v6]
)
