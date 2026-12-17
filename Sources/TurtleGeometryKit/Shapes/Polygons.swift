//
//  Polygons.swift
//  TurtleGeometryKit
//
//  # Polygons
//  Here is one of the simplest figures to draw: go `forward` some fixed amount, turn `right` some fixed
//  amount, and repeat this sequence over and over. This procedure is called `polygon`.
//
//  Polygons are a generalization of familiar figures such as squares, triangles and stars. Spend some time
//  exploring `polygon`, examining how the figures vary as you change the inputs. Observe that rather than
//  drawing each figure only once, `polygon` makes the turtle retrace the same path over and over.
//


extension Turtle {
    /// Goes `forward(side)` and turns `right(angle)`, 100 times over, retracing the figure once it closes.
    @discardableResult
    func polygon(side: Double, angle: Double) -> Self {
        for _ in 1...100 {
            forward(side)
            right(angle)
        }
        return self
    }
}

enum Polygons {

    /// A hexagon: turning 60 degrees six times brings the turtle back to its start.
    static func hexagon() -> Drawing {
        Turtle.draw { 🐢 in
            🐢.goto(600, 400)
            🐢.polygon(side: 200, angle: 60)
        }
    }

    /// A star: turning 144 degrees five times closes the figure after two full turns.
    static func star() -> Drawing {
        Turtle.draw { 🐢 in
            🐢.goto(150, 344)
            🐢.left(90)
            🐢.penColor(ColorPalette.amber.color)
            🐢.polygon(side: 500, angle: 144)
        }
    }

    static let shapes: [Shapes.Shape] = [
        Shapes.Shape(name: "hexagon", chapter: 4, chapterTitle: "Polygons", summary: "A polygon turning 60 degrees", draw: hexagon),
        Shapes.Shape(name: "star", chapter: 4, chapterTitle: "Polygons", summary: "A polygon turning 144 degrees", draw: star),
    ]
}
