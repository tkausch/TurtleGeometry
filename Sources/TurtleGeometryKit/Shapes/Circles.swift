//
//  Circles.swift
//  TurtleGeometryKit
//
//  # Circles
//  After all these straight line drawings, it is natural to ask whether the turtle can also draw curves -
//  circles, for example. One easy way to do this is to make the turtle go `forward` a little bit and then
//  turn `right` a little bit, and repeat this over and over. When we study the mathematics of turtle
//  geometry, we'll see that the turtle circle closes precisely when the turtle has turned through 360
//  degrees. So if we generate the circle in chunks of `forward(1)`, `right(1)`, the circle will close after
//  precisely 360 chunks.
//
//  The circle program actually draws regular "360-gons", of course, rather than "real" circles, but for the
//  purpose of making drawings on the display screen this difference is irrelevant - a screen consists of a
//  matrix of pixels.
//


/// If we repeat the basic chunk fewer than 360 times, we get circular arcs. For instance, 180 repetitions
/// give a semicircle, and 60 repetitions give a 60 degree arc. The following procedures draw left and right
/// arcs of `angle` degrees on a circle with the given `radius`. Each step moves one 360th of the
/// circumference and turns one degree.
extension Turtle {
    /// Draws an arc of `angle` degrees, curving clockwise, on a circle with the given `radius`.
    @discardableResult
    func arcRight(_ radius: Double, _ angle: Double) -> Self {
        let step = (radius * 2 * .pi) / 360
        for _ in 1...Int(angle) {
            forward(step)
            right(1)
        }
        return self
    }

    /// Draws an arc of `angle` degrees, curving counterclockwise, on a circle with the given `radius`.
    @discardableResult
    func arcLeft(_ radius: Double, _ angle: Double) -> Self {
        let step = (radius * 2 * .pi) / 360
        for _ in 1...Int(angle) {
            forward(step)
            left(1)
        }
        return self
    }

    /// Draws a petal from two 60 degree arcs of radius `size`; the turtle ends where it started,
    /// facing the same way.
    @discardableResult
    func petal(_ size: Double) -> Self {
        arcRight(size, 60)
        right(120)
        arcRight(size, 60)
        right(120)
        return self
    }

    /// Draws a wavy ray from four quarter arcs of radius `size`, alternating right and left.
    @discardableResult
    func ray(_ size: Double) -> Self {
        for _ in 1...2 {
            arcRight(size, 90)
            arcLeft(size, 90)
        }
        return self
    }
}

enum Circles {

    /// A circle made of 360 chunks of `forward(1)`, `right(1)`.
    static func circle() -> Drawing {
        Turtle.draw { 🐢 in
            for _ in 1...360 {
                🐢.forward(1)
                🐢.right(1)
            }
        }
    }

    /// Nine full circles, each rotated by 40 degrees.
    static func circles() -> Drawing {
        Turtle.draw { 🐢 in
            🐢.penColor(ColorPalette.lightBlue.color)
            for _ in 1...9 {
                🐢.arcRight(100, 360)
                🐢.right(40)
            }
        }
    }

    /// Using the `arcLeft` and `arcRight` procedures we can draw flower-like pictures.
    static func flower() -> Drawing {
        Turtle.draw { 🐢 in
            for _ in 1...6 {
                🐢.petal(150)
                🐢.right(60)
            }
        }
    }

    /// Another shape using arcs looks like a sun.
    static func sun() -> Drawing {
        Turtle.draw { 🐢 in
            🐢.goto(600, 200)
            🐢.penColor(ColorPalette.yellow.color)
            for _ in 1...9 {
                🐢.ray(30)
                🐢.right(160)
            }
        }
    }

    static let shapes: [Shapes.Shape] = [
        Shapes.Shape(name: "circle", chapter: 3, chapterTitle: "Circles", summary: "A circle made of 360 small steps", draw: circle),
        Shapes.Shape(name: "circles", chapter: 3, chapterTitle: "Circles", summary: "Nine circles, each rotated by 40 degrees", draw: circles),
        Shapes.Shape(name: "flower", chapter: 3, chapterTitle: "Circles", summary: "Six petals made of 60 degree arcs", draw: flower),
        Shapes.Shape(name: "sun", chapter: 3, chapterTitle: "Circles", summary: "Nine rays made of quarter arcs", draw: sun),
    ]
}
