//
//  Canvas.swift
//
//
//  Created by Thomas Kausch on 19.04.20.
//

import Foundation

/// The area a turtle draws on.
///
/// The origin is the top-left corner and the y-axis points down.
public struct Canvas: Sendable, Equatable {

    /// The canvas width (`x`) and height (`y`) in points.
    public let size: Vec2D

    /// The color the canvas is filled with before the turtle's lines are drawn.
    public let background: Color

    /// The canvas used when none is given: 800 × 800 points on black.
    public static let standard = Canvas(size: Vec2D(800, 800))

    /// The center of the canvas, where a turtle starts by default.
    public var center: Vec2D {
        size * 0.5
    }

    /// Creates a canvas with any background color.
    /// - Parameters:
    ///   - size: the width (`x`) and height (`y`) in points.
    ///   - background: the background color.
    public init(size: Vec2D, background: Color) {
        self.size = size
        self.background = background
    }

    /// Creates a canvas with a background from the palette.
    /// - Parameters:
    ///   - size: the width (`x`) and height (`y`) in points.
    ///   - color: the background color. Defaults to black.
    public init(size: Vec2D, color: ColorPalette = .black) {
        self.init(size: size, background: color.color)
    }

}
