//
//  main.swift
//  TurtleSamples
//
//  Renders every sample drawing to a PNG file:
//
//      swift run TurtleSamples [output-directory]
//
//  In Xcode 26 or later, open any sample file and its `#Playground` blocks show the drawings in the canvas.
//

import Foundation
import TurtleGeometry

let samples = Introduction.all + Procedures.all + Circles.all + Polygons.all

#if canImport(AppKit) || canImport(UIKit) && !os(watchOS)
let arguments = CommandLine.arguments.dropFirst()
let directory = URL(fileURLWithPath: arguments.first ?? "SampleOutput", isDirectory: true)
try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)

for sample in samples {
    let file = directory.appendingPathComponent("\(sample.name).png")
    guard let png = sample.drawing().pngData() else {
        print("🐢 could not render \(sample.name)")
        exit(1)
    }
    try png.write(to: file)
    print("🐢 \(file.path)")
}
#else
for sample in samples {
    print("🐢 \(sample.name): \(sample.drawing().lines.count) lines")
}
#endif
