//
//  Command.swift
//  TurtleSamples
//

import TurtleGeometryKit

/// What `TurtleSamples` was asked to do.
public enum Command: Equatable, Sendable {

    /// Render samples to PNG files. An empty list means all samples.
    case render(names: [String], options: RenderOptions)

    /// List the samples.
    case list

    /// Show the usage text.
    case help
}

/// Options for rendering samples.
public struct RenderOptions: Equatable, Sendable {

    /// The directory the PNG files are written to.
    public var output: String = "SampleOutput"

    /// The pixel scale: 2 gives 1600 × 1600 pixels for an 800 × 800 canvas.
    public var scale: Int = 2

    /// Open the images when done (macOS).
    public var open: Bool = false

    public init(output: String = "SampleOutput", scale: Int = 2, open: Bool = false) {
        self.output = output
        self.scale = scale
        self.open = open
    }
}

/// A command line that cannot be run.
public struct UsageError: Error, Equatable, CustomStringConvertible {
    public let description: String

    public init(_ description: String) {
        self.description = description
    }
}

extension Command {

    /// The usage text shown by `--help` and after a usage error.
    public static let usage = """
        USAGE: TurtleSamples [render] [<sample> ...] [options]
               TurtleSamples list

        Renders the Turtle Geometry samples to PNG files.

        COMMANDS:
          render (default)       Render the named samples, or all samples if none are named.
          list                   List the samples.

        OPTIONS:
          -o, --output <dir>     Output directory (default: SampleOutput).
          --scale <n>            Pixel scale, 1 to 8 (default: 2).
          --open                 Open the images when done (macOS).
          -h, --help             Show this help.

        EXAMPLES:
          swift run TurtleSamples
          swift run TurtleSamples render flower sun --open
          swift run TurtleSamples -o ~/Desktop/turtle --scale 1
        """

    /// Parses the command line arguments, without the program name.
    /// - Parameters:
    ///   - arguments: the arguments, e.g. `["render", "flower", "--open"]`.
    ///   - samples: the known samples, for checking sample names.
    /// - Returns: the command to run.
    public static func parse(_ arguments: [String], samples: [Sample] = Samples.all) throws(UsageError) -> Command {
        if arguments.contains("-h") || arguments.contains("--help") {
            return .help
        }

        var remaining = arguments[...]

        switch remaining.first {
        case "list":
            remaining.removeFirst()
            if let extra = remaining.first {
                throw UsageError("'list' takes no arguments, got '\(extra)'.")
            }
            return .list
        case "render":
            remaining.removeFirst()
        default:
            break
        }

        var names: [String] = []
        var options = RenderOptions()

        while let argument = remaining.popFirst() {
            switch argument {
            case "-o", "--output":
                guard let value = remaining.popFirst(), !value.hasPrefix("-") else {
                    throw UsageError("'\(argument)' needs a directory.")
                }
                options.output = value
            case "--scale":
                guard let value = remaining.popFirst(), let scale = Int(value), (1...8).contains(scale) else {
                    throw UsageError("'--scale' needs a number from 1 to 8.")
                }
                options.scale = scale
            case "--open":
                options.open = true
            case let option where option.hasPrefix("-"):
                throw UsageError("Unknown option '\(option)'.")
            case let name:
                guard let sample = samples.first(where: { $0.name.lowercased() == name.lowercased() }) else {
                    throw UsageError("Unknown sample '\(name)'. Run 'TurtleSamples list' to see all samples.")
                }
                if !names.contains(sample.name) {
                    names.append(sample.name)
                }
            }
        }

        return .render(names: names, options: options)
    }
}
