//
//  Introduction.swift
//  TurtleSamples
//
//  # Introduction to Turtle Geometry
//
//  ## Turtle Graphics
//  Imagine that you have control of a little creature called a turtle that exists in a mathematical plane
//  or, better yet, on a computer display screen. The turtle can respond to a few simple commands: `forward`
//  moves the turtle, in the direction it is facing, some number of units. `right` rotates it in place,
//  clockwise some number of degrees. `backward` and `left` cause the opposite movements. The number that
//  goes with a command to specify how much to move is called the command's input.
//
//  In describing the effects of these operations, we say that `forward` and `backward` change the turtle's
//  position (the point on the plane where the turtle is located); `right` and `left` change the turtle's
//  heading (the direction in which the turtle is facing).
//
//  The turtle can leave a trace of the places it has been: the position changing commands can cause lines
//  to appear on the screen. This is controlled by the commands `penUp` and `penDown`. When the pen is down
//  the turtle draws lines.
//

import TurtleGeometry

enum Introduction {

    /// Drawing on the screen by steering the turtle with `forward`, `backward`, `right` and `left`.
    /// The number in parentheses tells the turtle how many units to move or how many degrees to turn.
    static func funnyThing() -> Drawing {
        Turtle.draw { 🐢 in
            🐢.forward(100).right(90)
            🐢.forward(100).right(90)
            🐢.forward(50).right(90)
            🐢.forward(50).right(90)
            🐢.forward(100).right(90)
            🐢.forward(25).right(90)
            🐢.forward(25).right(90)
            🐢.forward(50)
        }
    }

    static let all: [(name: String, drawing: @Sendable () -> Drawing)] = [
        ("1-funnyThing", funnyThing),
    ]
}

#if canImport(Playgrounds)
import Playgrounds

#Playground("1 · Introduction") {
    let funnyThing = Introduction.funnyThing()
}
#endif
