//
//  Procedures.swift
//  TurtleGeometryKit
//
//  # Procedures
//  Turtle geometry would be rather dull if it did not allow us to teach the turtle new commands. But luckily
//  all we have to do to teach the turtle a new trick is to give it a list of commands it already knows. For
//  this we use the `extension` language feature to add a method to `Turtle`. For example, here's how to
//  define a method `doodle` that draws the figure from the introduction.
//


extension Turtle {
    /// Draws the figure from the introduction.
    @discardableResult
    func doodle() -> Self {
        forward(100).right(90)
        forward(100).right(90)
        forward(50).right(90)
        forward(50).right(90)
        forward(100).right(90)
        forward(25).right(90)
        forward(25).right(90)
        forward(50)
        return self
    }
}

enum Procedures {

    /// Now we can call `doodle` four times.
    static func doodles() -> Drawing {
        Turtle.draw { 🐢 in
            for _ in 1...4 {
                🐢.doodle()
            }
        }
    }

    /// Another approach to create new designs is rotating a simple doodle.
    static func rotatedDoodles() -> Drawing {
        Turtle.draw { 🐢 in
            🐢.penColor(ColorPalette.red.color)
            for _ in 1...9 {
                🐢.doodle()
                🐢.right(10)
                🐢.forward(50)
            }
        }
    }

    static let shapes: [Shapes.Shape] = [
        Shapes.Shape(name: "doodles", chapter: 2, chapterTitle: "Procedures", summary: "The doodle procedure called four times", draw: doodles),
        Shapes.Shape(name: "rotatedDoodles", chapter: 2, chapterTitle: "Procedures", summary: "Nine doodles, each rotated by 10 degrees", draw: rotatedDoodles),
    ]
}
