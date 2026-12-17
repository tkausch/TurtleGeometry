//
//  AngleTests.swift
//
//
//  Created by Thomas Kausch on 17.04.20.
//
import Foundation
import Testing
@testable import TurtleGeometryKit

struct AngleTests {

    @Test func initializerDegree() {
        let value = Double.random(in: 5...360)
        let angle = Angle(value)

        #expect(angle.value == value)
        #expect(angle.unit == .degree)
        #expect(angle.degree == value)
        #expect(angle.radian == value * (.pi / 180))
    }

    @Test func initializerRadian() {
        let value = Double.random(in: 0...(2 * .pi))
        let angle = Angle(value, unit: .radian)

        #expect(angle.value == value)
        #expect(angle.unit == .radian)
        #expect(angle.radian == value)
        #expect(Swift.abs(angle.degree - (value / .pi * 180)) < 1e-9)
    }

}
