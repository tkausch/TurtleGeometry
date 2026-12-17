//
//  Pen.swift
//  
//
//  Created by Thomas Kausch on 17.04.20.
//

import Foundation

/// The pen the turtle carries.
struct Pen: Sendable {

    /// Whether the pen is down, so that moving the turtle draws a line.
    var isDown = true

    /// The color of the lines the pen draws.
    var color: Color = ColorPalette.green.color

    /// The width of the lines the pen draws, in points.
    var width = 1
    
}
