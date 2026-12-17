// swift-tools-version:6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "TurtleGeometryKit",
    platforms: [
        .macOS(.v10_15),
        .iOS(.v13),
        .watchOS(.v6),
        .tvOS(.v13)
    ],
    products: [
        .library(
            name: "TurtleGeometryKit",
            targets: ["TurtleGeometryKit"]),
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-argument-parser", from: "1.8.0"),
    ],
    targets: [
        .target(
            name: "TurtleGeometryKit"),
        .executableTarget(
            name: "TurtleShapes",
            dependencies: [
                "TurtleGeometryKit",
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
            ]),
        .testTarget(
            name: "TurtleGeometryKitTests",
            dependencies: ["TurtleGeometryKit"]),
        .testTarget(
            name: "TurtleShapesTests",
            dependencies: ["TurtleShapes"]),
    ],
    swiftLanguageModes: [.v6]
)
