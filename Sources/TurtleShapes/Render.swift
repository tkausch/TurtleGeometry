//
//  Render.swift
//  TurtleShapes
//

import ArgumentParser
import Foundation
import TurtleGeometryKit

/// `TurtleShapes render`: renders shapes to PNG files. This is the default subcommand.
struct Render: ParsableCommand {

    static let configuration = CommandConfiguration(
        abstract: "Render the named shapes, or all shapes if none are named."
    )

    /// The shape names as given; after validation, the canonical names without duplicates.
    @Argument(help: ArgumentHelp("The shapes to render. Run 'TurtleShapes list' to see them all.",
                                 valueName: "shape"))
    var names: [String] = []

    /// The directory the PNG files are written to.
    @Option(name: .shortAndLong, help: ArgumentHelp("Output directory.", valueName: "dir"))
    var output = "ShapeOutput"

    /// The pixel scale: 2 gives 1600 × 1600 pixels for an 800 × 800 canvas.
    @Option(help: ArgumentHelp("Pixel scale, 1 to 8.", valueName: "n"))
    var scale = 2

    /// Whether to open the images when done (macOS).
    @Flag(help: "Open the images when done (macOS).")
    var open = false

    /// The shapes to render: the named ones in the order given, or all shapes if none are named.
    var shapes: [Shapes.Shape] {
        names.isEmpty ? Shapes.all : names.compactMap(Shapes.named)
    }

    mutating func validate() throws {
        guard (1...8).contains(scale) else {
            throw ValidationError("'--scale' needs a number from 1 to 8.")
        }
        var canonical: [String] = []
        for name in names {
            guard let shape = Shapes.named(name) else {
                throw ValidationError("Unknown shape '\(name)'. Run 'TurtleShapes list' to see all shapes.")
            }
            if !canonical.contains(shape.name) {
                canonical.append(shape.name)
            }
        }
        names = canonical
    }

    func run() throws {
        let directory = URL(fileURLWithPath: (output as NSString).expandingTildeInPath, isDirectory: true)
        do {
            try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        } catch {
            throw RenderError("Cannot create '\(directory.path)': \(error.localizedDescription)")
        }

        var files: [URL] = []
        for shape in shapes {
            let file = directory.appendingPathComponent(shape.fileName)
            guard let png = shape.draw().pngData(scale: scale) else {
                throw RenderError("Cannot render '\(shape.name)'.")
            }
            do {
                try png.write(to: file)
            } catch {
                throw RenderError("Cannot write '\(file.path)': \(error.localizedDescription)")
            }
            files.append(file)
            print("🐢 \(file.path)")
        }

        if open {
            try openFiles(files)
        }
    }

    private func openFiles(_ files: [URL]) throws {
        #if os(macOS)
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/open")
        process.arguments = files.map(\.path)
        do {
            try process.run()
            process.waitUntilExit()
        } catch {
            throw RenderError("Cannot open the images: \(error.localizedDescription)")
        }
        #else
        throw RenderError("'--open' is only supported on macOS.")
        #endif
    }
}

/// A failure while rendering, reported as `Error: <description>` with a non-zero exit code.
struct RenderError: Error, CustomStringConvertible {

    /// What went wrong, shown to the user.
    let description: String

    init(_ description: String) {
        self.description = description
    }
}
