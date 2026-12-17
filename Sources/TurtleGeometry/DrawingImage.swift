//
//  DrawingImage.swift
//
//
//  Created by Thomas Kausch on 17.12.26.
//

#if canImport(UIKit) && !os(watchOS)
import UIKit
/// The platform's image type: `UIImage` on iOS and tvOS, `NSImage` on macOS.
public typealias TurtleImage = UIImage
#elseif canImport(AppKit)
import AppKit
/// The platform's image type: `UIImage` on iOS and tvOS, `NSImage` on macOS.
public typealias TurtleImage = NSImage
#endif

#if canImport(UIKit) && !os(watchOS) || canImport(AppKit)

extension Drawing {

    /// The drawing rendered at the screen's scale (iOS, tvOS) or at 2× (macOS).
    public var image: TurtleImage {
        #if canImport(UIKit)
        return UIGraphicsImageRenderer(size: canvas.cgSize).image { context in
            render(in: context.cgContext)
        }
        #else
        guard let cgImage = cgImage(scale: 2) else {
            return NSImage(size: canvas.cgSize)
        }
        return NSImage(cgImage: cgImage, size: canvas.cgSize)
        #endif
    }

    /// The drawing as PNG data, for saving it to a file.
    public func pngData(scale: Int = 2) -> Data? {
        #if canImport(UIKit)
        let format = UIGraphicsImageRendererFormat()
        format.scale = CGFloat(scale)
        return UIGraphicsImageRenderer(size: canvas.cgSize, format: format).pngData { context in
            render(in: context.cgContext)
        }
        #else
        guard let cgImage = cgImage(scale: scale) else {
            return nil
        }
        return NSBitmapImageRep(cgImage: cgImage).representation(using: .png, properties: [:])
        #endif
    }

    #if !canImport(UIKit)
    private func cgImage(scale: Int) -> CGImage? {
        let width = Int(canvas.size.x) * scale
        let height = Int(canvas.size.y) * scale
        guard let colorSpace = CGColorSpace(name: CGColorSpace.sRGB),
              let context = CGContext(data: nil,
                                      width: width,
                                      height: height,
                                      bitsPerComponent: 8,
                                      bytesPerRow: 0,
                                      space: colorSpace,
                                      bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else {
            return nil
        }
        // Flip the coordinate system so that it matches UIKit: origin top-left, y-axis pointing down.
        context.translateBy(x: 0, y: CGFloat(height))
        context.scaleBy(x: CGFloat(scale), y: -CGFloat(scale))
        render(in: context)
        return context.makeImage()
    }
    #endif

    /// Draws the background and all lines into a context whose origin is the top-left corner.
    private func render(in context: CGContext) {
        context.setFillColor(canvas.background.cgColor)
        context.fill(CGRect(origin: .zero, size: canvas.cgSize))
        context.setLineCap(.round)
        for line in lines {
            context.setStrokeColor(line.color.cgColor)
            context.setLineWidth(CGFloat(line.width))
            context.beginPath()
            context.move(to: line.from.cgPoint)
            context.addLine(to: line.to.cgPoint)
            context.strokePath()
        }
    }
}

extension Drawing: CustomPlaygroundDisplayConvertible {
    /// Shows the drawing as a picture in playgrounds.
    public var playgroundDescription: Any {
        image
    }
}

#endif

#if canImport(CoreGraphics)
import CoreGraphics

extension Canvas {
    var cgSize: CGSize {
        CGSize(width: size.x, height: size.y)
    }
}

extension Vec2D {
    var cgPoint: CGPoint {
        CGPoint(x: x, y: y)
    }
}

extension Color {
    var cgColor: CGColor {
        CGColor(red: CGFloat(r) / 255.0, green: CGFloat(g) / 255.0, blue: CGFloat(b) / 255.0, alpha: 1.0)
    }
}
#endif
