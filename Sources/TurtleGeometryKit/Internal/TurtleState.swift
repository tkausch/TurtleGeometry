//
//  TurtleState.swift
//  
//
//  Created by Thomas Kausch on 12.04.20.
//

import Foundation

/// Everything that describes a turtle at one moment: where it is, where it faces, and its pen.
struct TurtleState: Sendable {

    /// The turtle's position in canvas coordinates: origin top-left, y-axis pointing down.
    var position: Vec2D = .origin

    /// The direction the turtle faces, as a unit vector. `(0, 1)` faces down the screen.
    var heading: Vec2D = Vec2D(0,1)

    /// The turtle's pen.
    var pen: Pen = Pen()
    
}
