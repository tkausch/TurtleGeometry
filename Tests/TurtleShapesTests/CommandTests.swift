//
//  CommandTests.swift
//  TurtleShapesTests
//
import ArgumentParser
import Testing
import TurtleGeometryKit
@testable import TurtleShapes

struct CommandTests {

    /// Parses `arguments` and expects a `render` command.
    private func render(_ arguments: [String]) throws -> Render {
        let command = try TurtleShapesCommand.parseAsRoot(arguments)
        return try #require(command as? Render)
    }

    /// The message ArgumentParser shows for a command line that cannot be run.
    private func errorMessage(_ arguments: [String]) -> String? {
        do {
            _ = try TurtleShapesCommand.parseAsRoot(arguments)
            return nil
        } catch {
            return TurtleShapesCommand.message(for: error)
        }
    }

    @Test func noArgumentsRendersAll() throws {
        let command = try render([])
        #expect(command.names.isEmpty)
        #expect(command.shapes.map(\.name) == Shapes.all.map(\.name))
        #expect(command.output == "ShapeOutput")
        #expect(command.scale == 2)
        #expect(command.open == false)
    }

    @Test func renderNamedShapes() throws {
        let command = try render(["render", "flower", "Sun", "flower"])
        #expect(command.names == ["flower", "sun"])
        #expect(command.shapes.map(\.name) == ["flower", "sun"])
    }

    @Test func renderWithoutSubcommand() throws {
        #expect(try render(["star"]).names == ["star"])
    }

    @Test func options() throws {
        let command = try render(["-o", "out", "--scale", "1", "--open"])
        #expect(command.names.isEmpty)
        #expect(command.output == "out")
        #expect(command.scale == 1)
        #expect(command.open)

        let named = try render(["render", "--output", "x", "hexagon"])
        #expect(named.names == ["hexagon"])
        #expect(named.output == "x")
    }

    @Test func list() throws {
        #expect(try TurtleShapesCommand.parseAsRoot(["list"]) is List)
    }

    @Test func listText() {
        let text = List.text(for: Shapes.all)
        #expect(text.hasPrefix("1 · Introduction\n  funnyThing"))
        #expect(text.contains("\n\n4 · Polygons\n"))
    }

    @Test(arguments: [["-h"], ["--help"], ["render", "flower", "--help"], ["list", "-h"]])
    func help(_ arguments: [String]) {
        #expect(throws: (any Error).self) {
            try TurtleShapesCommand.parseAsRoot(arguments)
        }
        #expect(errorMessage(arguments)?.contains("USAGE:") == true)
    }

    @Test(arguments: [
        (["unicorn"], "Unknown shape 'unicorn'. Run 'TurtleShapes list' to see all shapes."),
        (["--scale", "9"], "'--scale' needs a number from 1 to 8."),
        (["--fast"], "Unknown option '--fast'"),
        (["-o"], "Missing value for '-o <dir>'"),
        (["--scale", "two"], "The value 'two' is invalid for '--scale <n>'"),
        (["list", "flower"], "Unexpected argument 'flower'"),
    ])
    func usageErrors(_ arguments: [String], _ message: String) throws {
        let shown = try #require(errorMessage(arguments))
        #expect(shown.contains(message), "\(shown)")
    }
}
