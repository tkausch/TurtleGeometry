//
//  DrawingView.swift
//
//
//  Created by Thomas Kausch on 17.12.26.
//

#if canImport(SwiftUI)
import SwiftUI

/// Shows a `Drawing` in SwiftUI, scaled to fit the available space.
///
/// With an animation duration the turtle's lines appear one after another, in the order they were drawn.
/// The animation starts when the view is created:
///
/// ```swift
/// DrawingView(Turtle.draw { 🐢 in 🐢.forward(100) }, animationDuration: 3)
/// ```
@available(iOS 15, macOS 12, tvOS 15, watchOS 8, *)
public struct DrawingView: View {

    private let drawing: Drawing
    private let animationDuration: Double?
    private let start: Date

    /// Creates a view for `drawing`.
    /// - Parameters:
    ///   - drawing: the drawing to show.
    ///   - animationDuration: seconds to draw all lines one by one, or `nil` to show the finished drawing.
    public init(_ drawing: Drawing, animationDuration: Double? = nil) {
        self.drawing = drawing
        self.animationDuration = animationDuration
        self.start = Date()
    }

    public var body: some View {
        Group {
            if let animationDuration, animationDuration > 0 {
                TimelineView(.animation) { timeline in
                    let elapsed = timeline.date.timeIntervalSince(start)
                    canvas(progress: min(1, elapsed / animationDuration))
                }
            } else {
                canvas(progress: 1)
            }
        }
        .aspectRatio(drawing.canvas.size.x / drawing.canvas.size.y, contentMode: .fit)
    }

    private func canvas(progress: Double) -> some View {
        SwiftUI.Canvas { context, size in
            context.fill(Path(CGRect(origin: .zero, size: size)),
                         with: .color(drawing.canvas.background.swiftUIColor))
            context.scaleBy(x: size.width / drawing.canvas.size.x,
                            y: size.height / drawing.canvas.size.y)

            let count = Int((Double(drawing.lines.count) * progress).rounded())
            for line in drawing.lines.prefix(count) {
                var path = Path()
                path.move(to: CGPoint(x: line.from.x, y: line.from.y))
                path.addLine(to: CGPoint(x: line.to.x, y: line.to.y))
                context.stroke(path,
                               with: .color(line.color.swiftUIColor),
                               style: StrokeStyle(lineWidth: CGFloat(line.width), lineCap: .round))
            }
        }
    }
}

extension TurtleGeometryKit.Color {
    @available(iOS 15, macOS 12, tvOS 15, watchOS 8, *)
    var swiftUIColor: SwiftUI.Color {
        SwiftUI.Color(.sRGB, red: Double(r) / 255, green: Double(g) / 255, blue: Double(b) / 255)
    }
}

#endif
