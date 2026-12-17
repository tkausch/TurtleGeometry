//
//  SamplesTests.swift
//  TurtleSamplesTests
//
import Testing
import TurtleGeometry
@testable import TurtleSamplesKit

struct SamplesTests {

    @Test func namesAreUnique() {
        let names = Samples.all.map { $0.name.lowercased() }
        #expect(Set(names).count == names.count)
    }

    @Test func samplesAreInBookOrder() {
        let chapters = Samples.all.map(\.chapter)
        #expect(chapters == chapters.sorted())
    }

    @Test(arguments: Samples.all.map(\.name))
    func sampleDrawsInsideItsCanvas(_ name: String) throws {
        let sample = try #require(Samples.named(name))
        let drawing = sample.draw()

        #expect(!drawing.lines.isEmpty)
        for line in drawing.lines {
            for point in [line.from, line.to] {
                #expect((0...drawing.canvas.size.x).contains(point.x), "\(name) leaves the canvas at \(point)")
                #expect((0...drawing.canvas.size.y).contains(point.y), "\(name) leaves the canvas at \(point)")
            }
        }
    }

    @Test func namedIgnoresCase() {
        #expect(Samples.named("FLOWER")?.name == "flower")
        #expect(Samples.named("nothing") == nil)
    }
}
