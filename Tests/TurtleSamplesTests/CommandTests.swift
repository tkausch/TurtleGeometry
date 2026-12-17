//
//  CommandTests.swift
//  TurtleSamplesTests
//
import Testing
@testable import TurtleSamplesKit

struct CommandTests {

    @Test func noArgumentsRendersAll() throws {
        #expect(try Command.parse([]) == .render(names: [], options: RenderOptions()))
    }

    @Test func renderNamedSamples() throws {
        #expect(try Command.parse(["render", "flower", "Sun", "flower"])
                == .render(names: ["flower", "sun"], options: RenderOptions()))
    }

    @Test func renderWithoutSubcommand() throws {
        #expect(try Command.parse(["star"]) == .render(names: ["star"], options: RenderOptions()))
    }

    @Test func options() throws {
        let command = try Command.parse(["-o", "out", "--scale", "1", "--open"])
        #expect(command == .render(names: [], options: RenderOptions(output: "out", scale: 1, open: true)))
        #expect(try Command.parse(["render", "--output", "x", "hexagon"])
                == .render(names: ["hexagon"], options: RenderOptions(output: "x")))
    }

    @Test func list() throws {
        #expect(try Command.parse(["list"]) == .list)
    }

    @Test(arguments: [["-h"], ["--help"], ["render", "flower", "--help"], ["list", "-h"]])
    func help(_ arguments: [String]) throws {
        #expect(try Command.parse(arguments) == .help)
    }

    @Test(arguments: [
        (["unicorn"], "Unknown sample 'unicorn'. Run 'TurtleSamples list' to see all samples."),
        (["--fast"], "Unknown option '--fast'."),
        (["-o"], "'-o' needs a directory."),
        (["--output", "--open"], "'--output' needs a directory."),
        (["--scale", "9"], "'--scale' needs a number from 1 to 8."),
        (["--scale", "two"], "'--scale' needs a number from 1 to 8."),
        (["list", "flower"], "'list' takes no arguments, got 'flower'."),
    ])
    func usageErrors(_ arguments: [String], _ message: String) {
        #expect(throws: UsageError(message)) {
            try Command.parse(arguments)
        }
    }
}
