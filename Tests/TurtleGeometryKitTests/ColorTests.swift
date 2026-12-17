//
//  ColorTests.swift
//
//
//  Created by Thomas Kausch on 17.04.20.
//
import Testing
@testable import TurtleGeometryKit

struct ColorTests {

    @Test func validHexStringInitializer() throws {
        let red = try #require(Color(hex: "FF0000", name: "red"))
        let green = try #require(Color(hex: "00FF00", name: "green"))
        let blue = try #require(Color(hex: "0x0000FF", name: "blue"))
        let white = try #require(Color(hex: "0xFFFFFF", name: "white"))

        assertColors(red: red, green: green, blue: blue, white: white)
    }

    @Test(arguments: ["0XFFFFFF", "0xFF", "0xFF0000FF", "FFF0000", "GG0000", "0x-12345", "+12345"])
    func invalidHexColorInitializer(_ hex: String) {
        #expect(Color(hex: hex) == nil)
    }

    @Test func validRGBInitializer() {
        let red = Color(red: 255, green: 0, blue: 0, name: "red")
        let green = Color(red: 0, green: 255, blue: 0, name: "green")
        let blue = Color(red: 0, green: 0, blue: 255, name: "blue")
        let white = Color(red: 255, green: 255, blue: 255, name: "white")

        assertColors(red: red, green: green, blue: blue, white: white)
    }

    private func assertColors(red: Color, green: Color, blue: Color, white: Color) {
        #expect(red.r == 255 && red.g == 0 && red.b == 0)
        #expect(green.r == 0 && green.g == 255 && green.b == 0)
        #expect(blue.r == 0 && blue.g == 0 && blue.b == 255)
        #expect(white.r == 255 && white.g == 255 && white.b == 255)
    }

}
