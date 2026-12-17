//
//  Sample.swift
//  TurtleSamplesKit
//

import TurtleGeometry

/// One sample drawing from the Turtle Geometry book.
public struct Sample: Sendable {

    /// The name used on the command line and in the file name, e.g. `flower`.
    public let name: String

    /// The chapter number, used to order the samples and prefix the file names.
    public let chapter: Int

    /// The chapter title, e.g. `Circles`.
    public let chapterTitle: String

    /// A short description shown by `TurtleSamples list`.
    public let summary: String

    /// Draws the sample.
    public let draw: @Sendable () -> Drawing

    /// The PNG file name, e.g. `3-flower.png`.
    public var fileName: String {
        "\(chapter)-\(name).png"
    }

    public init(name: String, chapter: Int, chapterTitle: String, summary: String,
                draw: @escaping @Sendable () -> Drawing) {
        self.name = name
        self.chapter = chapter
        self.chapterTitle = chapterTitle
        self.summary = summary
        self.draw = draw
    }
}

/// All samples, in book order.
public enum Samples {

    public static let all: [Sample] =
        Introduction.samples + Procedures.samples + Circles.samples + Polygons.samples

    /// The sample with the given name, ignoring case.
    public static func named(_ name: String) -> Sample? {
        all.first { $0.name.lowercased() == name.lowercased() }
    }
}
