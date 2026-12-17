//
//  List.swift
//  TurtleShapes
//

import ArgumentParser
import TurtleGeometryKit

/// `TurtleShapes list`: prints the shapes by chapter, with their summaries.
struct List: ParsableCommand {

    static let configuration = CommandConfiguration(abstract: "List the shapes.")

    func run() {
        print(Self.text(for: Shapes.all))
    }

    /// The list as printed: a heading per chapter, then one line per shape with its summary.
    static func text(for shapes: [Shapes.Shape]) -> String {
        let width = shapes.map(\.name.count).max() ?? 0
        var lines: [String] = []
        var chapter: Int?
        for shape in shapes {
            if shape.chapter != chapter {
                if chapter != nil {
                    lines.append("")
                }
                chapter = shape.chapter
                lines.append("\(shape.chapter) · \(shape.chapterTitle)")
            }
            let padding = String(repeating: " ", count: width - shape.name.count)
            lines.append("  \(shape.name)\(padding)  \(shape.summary)")
        }
        return lines.joined(separator: "\n")
    }
}
