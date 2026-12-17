//
//  ShapesTests.swift
//  TurtleGeometryKitTests
//
import Testing
@testable import TurtleGeometryKit

struct ShapesTests {

    @Test func namesAreUnique() {
        let names = Shapes.all.map { $0.name.lowercased() }
        #expect(Set(names).count == names.count)
    }

    @Test func shapesAreInBookOrder() {
        let chapters = Shapes.all.map(\.chapter)
        #expect(chapters == chapters.sorted())
    }

    @Test(arguments: Shapes.all.map(\.name))
    func shapeDrawsInsideItsCanvas(_ name: String) throws {
        let shape = try #require(Shapes.named(name))
        let drawing = shape.draw()

        #expect(!drawing.lines.isEmpty)
        for line in drawing.lines {
            for point in [line.from, line.to] {
                #expect((0...drawing.canvas.size.x).contains(point.x), "\(name) leaves the canvas at \(point)")
                #expect((0...drawing.canvas.size.y).contains(point.y), "\(name) leaves the canvas at \(point)")
            }
        }
    }

    @Test func namedIgnoresCase() {
        #expect(Shapes.named("FLOWER")?.name == "flower")
        #expect(Shapes.named("nothing") == nil)
    }
}
