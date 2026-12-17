//
//  main.swift
//  TurtleSamples
//
//  Renders the Turtle Geometry samples to PNG files. Run `swift run TurtleSamples --help` for usage.
//

import Foundation
import TurtleGeometryKit

func printError(_ message: String) {
    FileHandle.standardError.write(Data("error: \(message)\n".utf8))
}

func list() {
    let width = Samples.all.map(\.name.count).max() ?? 0
    var chapter = 0
    for sample in Samples.all {
        if sample.chapter != chapter {
            chapter = sample.chapter
            print("\(chapter == 1 ? "" : "\n")\(chapter) · \(sample.chapterTitle)")
        }
        let padding = String(repeating: " ", count: width - sample.name.count)
        print("  \(sample.name)\(padding)  \(sample.summary)")
    }
}

func render(names: [String], options: RenderOptions) -> Int32 {
    let samples = names.isEmpty ? Samples.all : names.compactMap(Samples.named)
    let directory = URL(fileURLWithPath: (options.output as NSString).expandingTildeInPath, isDirectory: true)

    do {
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
    } catch {
        printError("Cannot create '\(directory.path)': \(error.localizedDescription)")
        return 1
    }

    var files: [URL] = []
    for sample in samples {
        let file = directory.appendingPathComponent(sample.fileName)
        guard let png = sample.draw().pngData(scale: options.scale) else {
            printError("Cannot render '\(sample.name)'.")
            return 1
        }
        do {
            try png.write(to: file)
        } catch {
            printError("Cannot write '\(file.path)': \(error.localizedDescription)")
            return 1
        }
        files.append(file)
        print("🐢 \(file.path)")
    }

    if options.open {
        #if os(macOS)
        let open = Process()
        open.executableURL = URL(fileURLWithPath: "/usr/bin/open")
        open.arguments = files.map(\.path)
        do {
            try open.run()
            open.waitUntilExit()
        } catch {
            printError("Cannot open the images: \(error.localizedDescription)")
            return 1
        }
        #else
        printError("'--open' is only supported on macOS.")
        #endif
    }
    return 0
}

do {
    switch try Command.parse(Array(CommandLine.arguments.dropFirst())) {
    case .help:
        print(Command.usage)
    case .list:
        list()
    case let .render(names, options):
        exit(render(names: names, options: options))
    }
} catch {
    printError(error.description)
    FileHandle.standardError.write(Data("\n\(Command.usage)\n".utf8))
    exit(64) // EX_USAGE
}
