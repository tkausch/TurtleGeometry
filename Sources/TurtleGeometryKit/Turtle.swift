//
//  Turtle.swift
//
//
//  Created by Thomas Kausch on 12.04.20.
//

import Foundation

/// A little creature on a plane that draws by moving around.
///
/// A turtle has a position, a heading (the direction it faces) and a pen. The pen has a color, a width,
/// and is either up or down. While the pen is down, every move draws a straight line.
///
/// Commands are relative to the turtle itself, such as "move forward 10 points" or "turn left 90 degrees".
/// Each command returns the turtle, so commands can be chained:
///
/// ```swift
/// let triangle = Turtle.draw { 🐢 in
///     for _ in 1...3 {
///         🐢.forward(200).right(120)
///     }
/// }
/// ```
///
/// Distances are in canvas points. The canvas origin is the top-left corner and the y-axis points down,
/// so `right` turns clockwise on the screen.
///
/// To get a picture, run the commands with `Turtle.draw(on:_:)` or
/// ``TurtleRunner``, which record the lines the turtle draws as a ``Drawing``. To teach the turtle a new
/// command, write an extension that calls the existing ones and returns `self`.
public class Turtle {

    /// The turtle's name.
    let name: String

    /// The runner that records the turtle's moves while it draws; `nil` when no one is watching.
    var delegate: TurtleDelegate?

    /// The turtle's position, heading and pen.
    var state = TurtleState()

    /// Creates a turtle at the canvas origin (top-left corner), facing down, with its pen down.
    ///
    /// Most drawings start with `Turtle.draw(on:_:)` instead, which puts a new
    /// turtle in the middle of the canvas.
    /// - Parameter name: the turtle's name.
    public init(name: String) {
        self.name = name
    }

    // MARK: - Pen operations

    /// Lifts the pen, so the turtle moves without drawing.
    /// - Returns: the turtle, for chaining commands.
    @discardableResult
    public func penUp() -> Self {
        state.pen.isDown = false
        delegate?.turtle(self, didPenDown: false)
        return self
    }

    /// Puts the pen down, so the turtle draws a line whenever it moves forward or backward.
    /// - Returns: the turtle, for chaining commands.
    @discardableResult
    public func penDown() -> Self {
        state.pen.isDown = true
        delegate?.turtle(self, didPenDown: true)
        return self
    }

    /// Sets the color of the lines the turtle draws from now on.
    ///
    /// ```swift
    /// 🐢.penColor(ColorPalette.amber.color)
    /// ```
    /// - Parameter color: the pen color.
    /// - Returns: the turtle, for chaining commands.
    @discardableResult
    public  func penColor(_ color: Color) -> Self {
        state.pen.color = color
        delegate?.turtle(self, didChangePenColor: color)
        return self
    }

    /// Sets the width of the lines the turtle draws from now on.
    /// - Parameter width: the line width in points.
    /// - Returns: the turtle, for chaining commands.
    @discardableResult
    public func penWidth(_ width: Int) -> Self {
        state.pen.width = width
        delegate?.turtle(self, didChangePenWidth: width)
        return self
    }

    // MARK: - Move operations

    /// Moves the turtle in the direction it is facing. If the pen is down, it draws a line.
    /// - Parameter distance: how far to move, in points. A negative distance moves backward.
    /// - Returns: the turtle, for chaining commands.
    @discardableResult
    public func forward(_ distance: Double) -> Self {
        state.position = state.position + state.heading * distance
        delegate?.turtle(self, didForward: distance)
        return self
    }

    /// Moves the turtle opposite to the direction it is facing, without turning it. If the pen is down,
    /// it draws a line.
    /// - Parameter distance: how far to move, in points.
    /// - Returns: the turtle, for chaining commands.
    @discardableResult
    public func backward(_ distance: Double) -> Self {
        state.position = state.position + state.heading * -distance
        delegate?.turtle(self, didBackward: distance)
        return self
    }

    /// Puts the turtle at a point on the canvas, keeping its heading.
    ///
    /// The turtle jumps there: no line is drawn, even when the pen is down.
    /// - Parameters:
    ///   - x: the x-coordinate in points, from the left edge.
    ///   - y: the y-coordinate in points, from the top edge.
    /// - Returns: the turtle, for chaining commands.
    @discardableResult
    public func goto(_ x: Double, _ y: Double) -> Self {
        state.position = Vec2D(x,y)
        delegate?.turtle(self, didGoto: state.position)
        return self
    }

    /// Rotates `heading` by `alpha` radians.
    fileprivate func newHeading(_ heading: Vec2D, _ alpha: Double) -> Vec2D {
        return Vec2D( heading.x * cos(alpha) - heading.y * sin(alpha) , heading.x * sin(alpha) + heading.y * cos(alpha) )
    }

    /// Turns the turtle in place: clockwise for a positive angle, counterclockwise for a negative one.
    ///
    /// Unlike ``right(_:)`` and ``left(_:)``, `turn` is not logged by ``TurtleRunner``.
    /// - Parameter angle: the angle in degrees.
    /// - Returns: the turtle, for chaining commands.
    @discardableResult
    public func turn(_ angle: Double) -> Self {
        let alpha = Angle(angle,unit: .degree).radian
        state.heading = newHeading(state.heading, alpha)
        return self
    }

    /// Turns the turtle clockwise in place.
    /// - Parameter angle: the angle in degrees.
    /// - Returns: the turtle, for chaining commands.
    @discardableResult
    public func right(_ angle: Double) -> Self {
        turn(angle)
        delegate?.turtle(self, didTurnRight: angle)
        return self
    }

    /// Turns the turtle counterclockwise in place.
    /// - Parameter angle: the angle in degrees.
    /// - Returns: the turtle, for chaining commands.
    @discardableResult
    public func left(_ angle: Double) -> Self {
        turn(-angle)
        delegate?.turtle(self, didTurnLeft: angle)
        return self
    }

    // MARK: - Random functions

    /// Turns the turtle clockwise by a random angle.
    /// - Parameter maxAngle: the largest angle in degrees; the turtle turns between 0 and `maxAngle`.
    ///   Must not be negative.
    /// - Returns: the turtle, for chaining commands.
    @discardableResult
    public func rightRND(_ maxAngle: Double) -> Self {
        let alpha = Double.random(in: 0...maxAngle)
        turn(alpha)
        delegate?.turtle(self, didTurnRightRND: alpha)
        return self
    }

    /// Turns the turtle counterclockwise by a random angle.
    /// - Parameter maxAngle: the largest angle in degrees; the turtle turns between 0 and `maxAngle`.
    ///   Must not be negative.
    /// - Returns: the turtle, for chaining commands.
    @discardableResult
    public func leftRND(_ maxAngle: Double) -> Self {
        let alpha = Double.random(in: 0...maxAngle)
        turn(-alpha)
        delegate?.turtle(self, didTurnLeftRND: alpha)
        return self
    }

    /// Moves the turtle a random distance in the direction it is facing. If the pen is down, it draws
    /// a line.
    /// - Parameter maxDistance: the largest distance in points; the turtle moves between 0 and
    ///   `maxDistance`. Must not be negative.
    /// - Returns: the turtle, for chaining commands.
     @discardableResult
     public func forwardRND(_ maxDistance: Double) -> Self {
         let distance = Double.random(in: 0...maxDistance)
         state.position = state.position + state.heading * distance
         delegate?.turtle(self, didForwardRND: distance)
         return self
     }

    /// Moves the turtle a random distance opposite to the direction it is facing. If the pen is down,
    /// it draws a line.
    /// - Parameter maxDistance: the largest distance in points; the turtle moves between 0 and
    ///   `maxDistance`. Must not be negative.
    /// - Returns: the turtle, for chaining commands.
     @discardableResult
     public func backwardRND(_ maxDistance: Double) -> Self {
         let distance = Double.random(in: 0...maxDistance)
         state.position = state.position + state.heading * -distance
         delegate?.turtle(self, didBackwardRND: distance)
         return self
     }


    /// Sets the pen to a random color.
    /// - Returns: the turtle, for chaining commands.
    @discardableResult
    public func randomColor() -> Self {
        penColor(Color.random())
        return self
    }

    /// Sets the pen to a random width.
    /// - Parameter maxWidth: the largest width in points; the width is between 1 and `maxWidth`.
    ///   Defaults to 20. Must be at least 1.
    /// - Returns: the turtle, for chaining commands.
    @discardableResult
    public func randomPenWidth(_ maxWidth: Int = 20) -> Self {
        penWidth(Int.random(in: 1...maxWidth))
        return self
    }
}
