//
//  ColorPaletteTests.swift
//
//
//  Created by Thomas Kausch on 17.04.20.
//
import Testing
@testable import TurtleGeometryKit

struct ColorPaletteTests {

    @Test(arguments: ColorPalette.allCases)
    func colorPaletteIsValid(_ palette: ColorPalette) {
        #expect(palette.color.name == palette.rawValue)
    }

    @Test func someColors() {
        #expect(Color(hex: "F44336") == ColorPalette.red.color)
        #expect(Color(hex: "CDDC39") == ColorPalette.lime.color)
    }
}
