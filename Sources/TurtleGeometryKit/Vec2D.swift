//
//  Vec2D.swift
//
//
//  Created by Thomas Kausch on 12.04.20.
//

import Foundation

/// A two-dimensional vector, used for points on the canvas, sizes and directions.
///
/// On the canvas, `x` grows to the right and `y` grows downward from the top-left corner.
///
/// Vectors can be added and subtracted, and scaled by a number:
///
/// ```swift
/// let a = Vec2D(100, 50)
/// let b = Vec2D(20, 30)
/// a + b       // (120.0,80.0)
/// a * 0.5     // (50.0,25.0)
/// a * b       // 3500.0, the dot product
/// abs(b - a)  // the distance between a and b
/// ```
public struct Vec2D: Equatable, Sendable, CustomStringConvertible {

    /// The horizontal component.
    public let x: Double

    /// The vertical component.
    public let y: Double

    /// The components in parentheses, e.g. `(100.0,50.0)`.
    public var description: String {
        return "(\(x),\(y))"
    }

    /// The zero vector, the top-left corner of the canvas.
    static let origin = Vec2D()

    /// Creates a vector from integer components.
    public init(_ x: Int, _ y: Int) {
        self.init(Double(x), Double(y))
    }

    /// Creates a vector; without arguments, the zero vector.
    public init(_ x: Double = 0, _ y: Double = 0) {
        self.x = x
        self.y = y
    }

    /// Returns `true` if both components are equal.
    public static func == (lhs: Self, rhs: Self) -> Bool {
        return lhs.x == rhs.x && lhs.y == rhs.y
    }

}

/// Adds two vectors component by component.
public func + (lhs: Vec2D, rhs: Vec2D) -> Vec2D {
    return Vec2D(lhs.x + rhs.x, lhs.y + rhs.y)
}

/// Subtracts `rhs` from `lhs` component by component.
public func - (lhs: Vec2D, rhs: Vec2D) -> Vec2D {
    return Vec2D(lhs.x - rhs.x, lhs.y - rhs.y)
}

/// The dot product of two vectors: `lhs.x * rhs.x + lhs.y * rhs.y`.
public func * (lhs: Vec2D, rhs: Vec2D) -> Double {
    return lhs.x * rhs.x + lhs.y * rhs.y
}

/// Scales a vector by a number.
public func * (lhs: Double, rhs: Vec2D) -> Vec2D {
    return Vec2D(lhs * rhs.x, lhs * rhs.y)
}

/// Scales a vector by a number.
public func * (lhs: Vec2D, rhs: Double) -> Vec2D {
    return Vec2D(lhs.x * rhs, lhs.y * rhs)
}

/// The length of a vector.
public func abs(_ vec: Vec2D) -> Double {
    return (vec.x * vec.x + vec.y * vec.y).squareRoot()
}

/// The angle in radians between a vector and the x-axis, from -π/2 to π/2.
///
/// The result is computed from `y` alone, so it does not tell vectors pointing left from vectors
/// pointing right: `angle(Vec2D(1, 1))` and `angle(Vec2D(-1, 1))` are both π/4. It is `NaN` for the
/// zero vector.
public func angle(_ vec: Vec2D) -> Double {
    return asin(vec.y / abs(vec))
}
