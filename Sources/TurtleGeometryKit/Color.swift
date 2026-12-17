//
//  Color.swift
//
//
//  Created by Thomas Kausch on 12.04.20.
//

import Foundation

/// An opaque RGB color with a name, used for the turtle's pen and the canvas background.
///
/// Use a color from ``ColorPalette``, or make your own:
///
/// ```swift
/// let sky = Color(hex: "87CEEB", name: "sky")!
/// let gold = Color(red: 255, green: 215, blue: 0, name: "gold")
/// ```
///
/// The name is only for display: two colors with the same components are equal, whatever their names.
public struct Color: CustomStringConvertible, Equatable, Sendable {

    /// The red component, from 0 to 255.
    public let r: UInt8

    /// The green component, from 0 to 255.
    public let g: UInt8

    /// The blue component, from 0 to 255.
    public let b: UInt8

    /// The color's name, shown in ``description`` and in the turtle's log.
    public let name: String

    /// Creates a color from its red, green and blue components.
    /// - Parameters:
    ///   - red: the red component, from 0 to 255.
    ///   - green: the green component, from 0 to 255.
    ///   - blue: the blue component, from 0 to 255.
    ///   - name: the color's name.
    public init(red: UInt8, green: UInt8, blue: UInt8, name: String) {
        self.r = red
        self.g = green
        self.b = blue
        self.name = name
    }

    /// Creates a color from a hexadecimal string such as `"F44336"` or `"0xF44336"`.
    ///
    /// The string has two hex digits each for red, green and blue, optionally after a `0x` prefix.
    /// - Parameters:
    ///   - hex: the color as `RRGGBB` or `0xRRGGBB`.
    ///   - name: the color's name. Defaults to `hex`.
    /// - Returns: the color, or `nil` if `hex` is not a valid hex color.
    public init?(hex: String, name: String? = nil) {

        guard (hex.hasPrefix("0x") && hex.count == 8) || hex.count == 6 else {
            return nil
        }

        let digits = hex.hasPrefix("0x") ? hex.dropFirst(2) : Substring(hex)

        guard digits.allSatisfy(\.isHexDigit), let color = UInt32(digits, radix: 16) else {
            return nil
        }

        let red = UInt8((color & 0xFF0000) >> 16)
        let green = UInt8((color & 0x00FF00) >> 8)
        let blue = UInt8(color & 0x0000FF)
        self.init(red: red, green: green, blue: blue, name: name ?? hex)

    }


    // MARK: - Random

    /// A color with random red, green and blue components, named `random Color`.
    public static func random() -> Color {
        return Color(red: UInt8.random(in: 0...255), green: UInt8.random(in: 0...255), blue: UInt8.random(in: 0...255)  , name: "random Color")
    }


    // MARK: - CustomStringConvertible

    /// The name followed by the components, e.g. `red(244,67,54)`.
    public var description: String {
        return "\(name)(\(r),\(g),\(b))"
    }

    // MARK: - Equatable

    /// Returns `true` if both colors have the same red, green and blue components. Names are ignored.
    public static func == (lhs: Self, rhs: Self) -> Bool {
        return  lhs.r == rhs.r && lhs.g == rhs.g && lhs.b == rhs.b
    }

}

