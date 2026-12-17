//
//  Angle.swift
//  
//
//  Created by Thomas Kausch on 12.04.20.
//

import Foundation


/// An angle in degrees or radians, convertible to either unit.
struct Angle: Sendable {

    /// The unit an angle's value is given in.
    enum Unit: String, Sendable {
        case degree
        case radian
    }

    /// The angle value, in `unit`.
    let value: Double

    /// The unit of `value`.
    let unit: Unit

    /// An angle of zero degrees.
    static let zero = Angle(0)

    /// Creates an angle.
    /// - Parameters:
    ///   - value: the size of the angle.
    ///   - unit: the unit of `value`. Defaults to degrees.
    init(_ value: Double, unit: Unit = .degree) {
        self.value = value
        self.unit = unit
    }

    /// The angle in degrees.
    var degree: Double  {
        switch unit {
            case .degree: return value
            case .radian: return value * (180.0 / .pi)
        }
    }

    /// The angle in radians.
    var radian: Double  {
        switch unit {
            case .degree: return value * (.pi / 180.0)
            case .radian: return value
        }
    }

}
