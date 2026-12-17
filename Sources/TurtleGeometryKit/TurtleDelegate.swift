//
//  TurtleDelegate.swift
//
//
//  Created by Thomas Kausch on 19.04.20.
//

import Foundation


/// Receives a message after each turtle command, with the turtle's state already updated.
///
/// ``TurtleRunner`` uses these messages to log the commands and to record a line for every move made
/// with the pen down. The `RND` variants report the random amount that was chosen.
protocol TurtleDelegate {

    /// The turtle jumped to `aPoint` without drawing.
    func turtle(_ turtle: Turtle, didGoto aPoint: Vec2D)

    /// The turtle moved `distance` points forward.
    func turtle(_ turtle: Turtle, didForward distance: Double)

    /// The turtle moved `distance` points backward.
    func turtle(_ turtle: Turtle, didBackward distance: Double)

    /// The turtle put its pen down (`true`) or lifted it (`false`).
    func turtle(_ turtle: Turtle, didPenDown: Bool)

    /// The turtle changed its pen color to `aColor`.
    func turtle(_ turtle: Turtle, didChangePenColor aColor: Color)

    /// The turtle changed its pen width to `aWidth` points.
    func turtle(_ turtle: Turtle, didChangePenWidth aWidth: Int)

    /// The turtle turned `aAngle` degrees clockwise.
    func turtle(_ turtle: Turtle, didTurnRight aAngle: Double)

    /// The turtle turned `aAngle` degrees counterclockwise.
    func turtle(_ turtle: Turtle, didTurnLeft aAngle: Double)

    /// The turtle turned a random `aAngle` degrees clockwise.
    func turtle(_ turtle: Turtle, didTurnRightRND aAngle: Double)

    /// The turtle turned a random `aAngle` degrees counterclockwise.
    func turtle(_ turtle: Turtle, didTurnLeftRND aAngle: Double)

    /// The turtle moved a random `distance` points forward.
    func turtle(_ turtle: Turtle, didForwardRND distance: Double)

    /// The turtle moved a random `distance` points backward.
    func turtle(_ turtle: Turtle, didBackwardRND distance: Double)
}
