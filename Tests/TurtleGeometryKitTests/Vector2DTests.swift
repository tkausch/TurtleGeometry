//
//  Vector2DTests.swift
//
//
//  Created by Thomas Kausch on 17.04.20.
//
import Testing
@testable import TurtleGeometryKit

struct Vector2DTests {

    @Test func initializer() {
        let x = 179836.0
        let y = 899087.4

        let vec = Vec2D(x, y)

        #expect(vec.x == x && vec.y == y)
    }

    @Test func vectorAddition() {
        let a = randomVec2D()
        let b = randomVec2D()
        let c = Vec2D(a.x + b.x, a.y + b.y)

        #expect(a + b == c)
        #expect(b + a == c)
    }

    @Test func vectorSubtraction() {
        let a = randomVec2D()
        let b = randomVec2D()
        let c = Vec2D(a.x - b.x, a.y - b.y)

        #expect(a - b == c)
    }

    @Test func vectorProduct() {
        let a = randomVec2D()
        let b = randomVec2D()
        let c = a.x * b.x + a.y * b.y

        #expect(a * b == c)
    }

    @Test func scalarVectorProduct() {
        let a = Double.random(in: -1000...1000)
        let b = randomVec2D()
        let c = Vec2D(a * b.x, a * b.y)

        #expect(a * b == c)
        #expect(b * a == c)
    }

    @Test func vectorAbs() {
        let vec = randomVec2D()
        let r = (vec.x * vec.x + vec.y * vec.y).squareRoot()

        #expect(abs(vec) == r)
    }

    private func randomVec2D() -> Vec2D {
        Vec2D(Double.random(in: -1000...1000), Double.random(in: -1000...1000))
    }

}
