//
//  DrawingTests.swift
//
//
//  Created by Thomas Kausch on 17.12.26.
//
import Foundation
import Testing
@testable import TurtleGeometryKit

struct DrawingTests {

    @Test func turtleStartsInCenterFacingDown() throws {
        let drawing = Turtle.draw { 🐢 in
            🐢.forward(100)
        }

        let line = try #require(drawing.lines.first)
        #expect(drawing.lines.count == 1)
        #expect(line.from == Vec2D(400, 400))
        #expect(line.to == Vec2D(400, 500))
        #expect(line.color == ColorPalette.green.color)
        #expect(line.width == 2)
        #expect(drawing.canvas == .standard)
    }

    @Test func squareHasFourLinesAndEndsWhereItStarted() throws {
        let drawing = Turtle.draw { 🐢 in
            for _ in 1...4 {
                🐢.forward(100).right(90)
            }
        }

        #expect(drawing.lines.count == 4)
        let first = try #require(drawing.lines.first)
        let last = try #require(drawing.lines.last)
        #expect(abs(last.to - first.from) < 1e-9)
    }

    @Test func penUpMovesWithoutDrawing() {
        let drawing = Turtle.draw { 🐢 in
            🐢.penUp().forward(50).penDown().forward(50)
        }

        #expect(drawing.lines.map(\.from) == [Vec2D(400, 450)])
    }

    @Test func gotoMovesWithoutDrawing() {
        let drawing = Turtle.draw { 🐢 in
            🐢.goto(100, 100).forward(10)
        }

        #expect(drawing.lines == [Drawing.Line(from: Vec2D(100, 100), to: Vec2D(100, 110),
                                               color: ColorPalette.green.color, width: 2)])
    }

    @Test func penColorAndWidthApplyToFollowingLines() {
        let drawing = Turtle.draw { 🐢 in
            🐢.forward(10).penColor(ColorPalette.red.color).penWidth(5).forward(10)
        }

        #expect(drawing.lines.map(\.color) == [ColorPalette.green.color, ColorPalette.red.color])
        #expect(drawing.lines.map(\.width) == [2, 5])
    }

    @Test func randomMovesDrawLines() {
        let drawing = Turtle.draw { 🐢 in
            🐢.forwardRND(100).backwardRND(100)
        }

        #expect(drawing.lines.count == 2)
    }

    @Test func customCanvasIsKept() {
        let canvas = Canvas(size: Vec2D(200, 100), color: .white)
        let drawing = Turtle.draw(on: canvas) { 🐢 in
            🐢.forward(10)
        }

        #expect(drawing.canvas.background == ColorPalette.white.color)
        #expect(drawing.lines.first?.from == Vec2D(100, 50))
    }

    #if canImport(AppKit) || canImport(UIKit) && !os(watchOS)
    @Test func rendersPNG() throws {
        let drawing = Turtle.draw(on: Canvas(size: Vec2D(20, 10))) { 🐢 in
            🐢.forward(5)
        }

        let png = try #require(drawing.pngData(scale: 1))
        #expect(png.starts(with: [0x89, 0x50, 0x4E, 0x47]))
    }
    #endif
}
