//
//  Drawing.swift
//
//
//  Created by Thomas Kausch on 17.12.26.
//

import Foundation

/// The result of running turtle commands: the canvas and every line the turtle drew on it, in order.
///
/// A drawing is a plain value. Render it with `image` (iOS, tvOS, macOS) or show it, optionally
/// animated, with `DrawingView` in SwiftUI. In a playground it shows up as a picture.
public struct Drawing: Sendable, Equatable {

    /// One straight line drawn by the turtle's pen.
    public struct Line: Sendable, Equatable {

        /// Where the line starts, in canvas coordinates.
        public let from: Vec2D

        /// Where the line ends, in canvas coordinates.
        public let to: Vec2D

        /// The pen color when the line was drawn.
        public let color: Color

        /// The pen width in points when the line was drawn.
        public let width: Int

        /// Creates a line.
        public init(from: Vec2D, to: Vec2D, color: Color, width: Int) {
            self.from = from
            self.to = to
            self.color = color
            self.width = width
        }
    }

    /// The canvas the lines were drawn on.
    public let canvas: Canvas

    /// The lines in the order the turtle drew them.
    public let lines: [Line]

    /// Creates a drawing from lines, for example to build one without a turtle.
    public init(canvas: Canvas, lines: [Line]) {
        self.canvas = canvas
        self.lines = lines
    }
}

extension Turtle {

    /// Creates a turtle in the middle of the canvas, lets it run `actions`, and returns what it drew.
    ///
    /// The turtle starts facing down with a green pen of width 2.
    ///
    /// ```swift
    /// let square = Turtle.draw { 🐢 in
    ///     for _ in 1...4 {
    ///         🐢.forward(100).right(90)
    ///     }
    /// }
    /// ```
    /// - Parameters:
    ///   - canvas: the canvas to draw on, 800 × 800 points on black by default.
    ///   - actions: the commands for the turtle.
    /// - Returns: the drawing.
    public static func draw(on canvas: Canvas = .standard, _ actions: (Turtle) -> Void) -> Drawing {
        let turtle = Turtle(name: "DefaultTurtle")
        turtle.state.position = canvas.center
        turtle.state.pen.color = ColorPalette.green.color
        turtle.state.pen.width = 2
        turtle.state.pen.isDown = true
        return turtle.draw(on: canvas, actions)
    }

    /// Lets this turtle run `actions` from its current state and returns what it drew.
    /// - Parameters:
    ///   - canvas: the canvas to draw on, 800 × 800 points on black by default.
    ///   - actions: the commands for the turtle.
    /// - Returns: the drawing.
    public func draw(on canvas: Canvas = .standard, _ actions: (Turtle) -> Void) -> Drawing {
        TurtleRunner(logging: false).draw(turtle: self, canvas: canvas, actions: actions)
    }
}
