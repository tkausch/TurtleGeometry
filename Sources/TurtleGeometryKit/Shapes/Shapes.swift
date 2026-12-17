//
//  Shapes.swift
//  TurtleGeometryKit
//


/// The shapes from the Turtle Geometry book.
///
/// ```swift
/// for shape in Shapes.all {
///     print(shape.chapterTitle, shape.name, shape.summary)
/// }
/// let flower = Shapes.named("flower")?.draw()
/// ```
public enum Shapes {

    /// One shape from the Turtle Geometry book.
    ///
    /// It is nested in ``Shapes`` so that it does not clash with SwiftUI's `Shape` in apps that import both.
    public struct Shape: Sendable {

        /// The name used on the command line and in the file name, e.g. `flower`.
        public let name: String

        /// The chapter number, used to order the shapes and prefix the file names.
        public let chapter: Int

        /// The chapter title, e.g. `Circles`.
        public let chapterTitle: String

        /// A short description shown by `TurtleShapes list`.
        public let summary: String

        /// Draws the shape.
        public let draw: @Sendable () -> Drawing

        /// The PNG file name, e.g. `3-flower.png`.
        public var fileName: String {
            "\(chapter)-\(name).png"
        }

        /// Creates a shape.
        /// - Parameters:
        ///   - name: the shape's name, unique among all shapes.
        ///   - chapter: the chapter number.
        ///   - chapterTitle: the chapter title.
        ///   - summary: a one-line description.
        ///   - draw: the function that draws the shape.
        public init(name: String, chapter: Int, chapterTitle: String, summary: String,
                    draw: @escaping @Sendable () -> Drawing) {
            self.name = name
            self.chapter = chapter
            self.chapterTitle = chapterTitle
            self.summary = summary
            self.draw = draw
        }
    }

    /// All shapes, in book order: by chapter, then as they appear in the chapter.
    public static let all: [Shape] =
        Introduction.shapes + Procedures.shapes + Circles.shapes + Polygons.shapes

    /// The shape with the given name, ignoring case.
    public static func named(_ name: String) -> Shape? {
        all.first { $0.name.lowercased() == name.lowercased() }
    }
}
