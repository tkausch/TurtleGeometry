//
//  TurtleRunner.swift
//
//  Created by Thomas Kausch on 19.04.20.
//

import Foundation

/// Runs turtle commands and records the turtle's trace as a `Drawing`.
///
/// On iOS, tvOS and macOS, `run` also renders the trace into an image (`UIImage` or `NSImage`).
/// The origin is the top-left corner of the canvas and the y-axis points down.
public final class TurtleRunner {

    /// Whether every turtle command is printed to the console.
    public let isLogging: Bool

    private var previousState: TurtleState?

    private var lines: [Drawing.Line] = []

    /// Creates a runner.
    /// - Parameter logging: print every turtle command to the console. Defaults to `true`.
    public init(logging: Bool = true) {
        self.isLogging = logging
    }

    /// Lets `turtle` run `actions` and returns what it drew on `canvas`.
    public func draw(turtle: Turtle, canvas: Canvas, actions: (Turtle) -> Void) -> Drawing {
        turtle.delegate = self
        previousState = turtle.state
        lines = []
        defer {
            turtle.delegate = nil
            previousState = nil
            lines = []
        }

        log("\n🐢 START DRAWING")
        actions(turtle)
        return Drawing(canvas: canvas, lines: lines)
    }

    #if canImport(UIKit) && !os(watchOS) || canImport(AppKit)

    /// Lets a new turtle in the middle of an 800 × 800 canvas run `actions` and returns the image it drew.
    public func run(actions: (Turtle) -> Void) -> TurtleImage {
        let turtle = Turtle(name: "DefaultTurtle")
        let canvas = Canvas.standard
        turtle.state.position = canvas.center
        turtle.state.pen.color = ColorPalette.green.color
        turtle.state.pen.width = 2
        turtle.state.pen.isDown = true
        return run(turtle: turtle, canvas: canvas, actions: actions)
    }

    /// Lets `turtle` run `actions` and returns the image it drew on `canvas`.
    public func run(turtle: Turtle, canvas: Canvas, actions: (Turtle) -> Void) -> TurtleImage {
        draw(turtle: turtle, canvas: canvas, actions: actions).image
    }

    #endif

    private func log(_ message: @autoclosure () -> String) {
        if isLogging {
            print(message())
        }
    }
}

extension TurtleRunner : TurtleDelegate {
    
    func turtle(_ turtle: Turtle, didGoto aPoint: Vec2D) {
        log("🐢 GOTO\(aPoint)")
        previousState = turtle.state
    }
    
    func turtle(_ turtle: Turtle, didForward distance: Double) {
        log("🐢 FORWARD(\(distance))")
        drawMove(of: turtle)
    }
    
    func turtle(_ turtle: Turtle, didBackward distance: Double) {
        log("🐢 BACKWARD(\(distance))")
        drawMove(of: turtle)
    }
    
    
    func turtle(_ turtle: Turtle, didPenDown: Bool) {
        log("🐢 PEN\(didPenDown ? "DOWN":"UP")")
        previousState = turtle.state
    }
    
    func turtle(_ turtle: Turtle, didChangePenColor aColor: Color) {
        log("🐢 PENCOLOR(\(aColor))")
        previousState = turtle.state
    }
    
    func turtle(_ turtle: Turtle, didChangePenWidth aWidth: Int) {
        log("🐢 PENWIDTH(\(aWidth))")
        previousState = turtle.state
    }
    
    func turtle(_ turtle: Turtle, didTurnRight aAngle: Double) {
        log("🐢 RIGHT(\(aAngle))")
        previousState = turtle.state
    }
    
    func turtle(_ turtle: Turtle, didTurnLeft aAngle: Double) {
        log("🐢 LEFT(\(aAngle))")
        previousState = turtle.state
    }
    
    func turtle(_ turtle: Turtle, didTurnRightRND aAngle: Double) {
        log("🐢 RIGHTRND(\(aAngle))")
        previousState = turtle.state
    }
    
    func turtle(_ turtle: Turtle, didTurnLeftRND aAngle: Double) {
        log("🐢 LEFTRND(\(aAngle))")
        previousState = turtle.state
    }
    
    func turtle(_ turtle: Turtle, didForwardRND distance: Double) {
        log("🐢 FORWARDRND(\(distance))")
        drawMove(of: turtle)
    }
    
    func turtle(_ turtle: Turtle, didBackwardRND distance: Double) {
        log("🐢 BACKWARDRND(\(distance))")
        drawMove(of: turtle)
    }
    
    
    /// Draws a line from the previous to the current turtle position if the pen is down.
    private func drawMove(of turtle: Turtle) {
        if let previousState = previousState, turtle.state.pen.isDown {
            let currentState = turtle.state
            drawLine(from: previousState.position,
                     to: currentState.position,
                     color: currentState.pen.color,
                     width: currentState.pen.width)
        }
        previousState = turtle.state
    }

    private func drawLine(from: Vec2D, to: Vec2D, color: Color, width: Int) {
        lines.append(Drawing.Line(from: from, to: to, color: color, width: width))
    }

}
