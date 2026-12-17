//
//  TurtleShapesCommand.swift
//  TurtleShapes
//
//  Renders the Turtle Geometry shapes to PNG files. Run `swift run TurtleShapes --help` for usage.
//

import ArgumentParser

/// The `TurtleShapes` command line tool.
///
/// `render` is the default subcommand, so `TurtleShapes flower --open` is the same as
/// `TurtleShapes render flower --open`.
@main
struct TurtleShapesCommand: ParsableCommand {

    static let configuration = CommandConfiguration(
        commandName: "TurtleShapes",
        abstract: "Renders the Turtle Geometry shapes to PNG files.",
        discussion: """
            EXAMPLES:
              swift run TurtleShapes
              swift run TurtleShapes render flower sun --open
              swift run TurtleShapes -o ~/Desktop/turtle --scale 1
            """,
        subcommands: [Render.self, List.self],
        defaultSubcommand: Render.self
    )
}
