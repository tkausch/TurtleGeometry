# 🐢 Geometry in Swift

[![Swift](https://img.shields.io/badge/Swift-6-blue.svg)](https://swift.org)
[![Xcode](https://img.shields.io/badge/Xcode-16+-blue.svg)]()
![License](https://img.shields.io/badge/license-GPL-blue)


This Swift framework makes it surprisingly easy to start creating amazing shapes using a turtle. It is a  [turtle graphics](https://en.wikipedia.org/wiki/Turtle_graphics)  engine written in Swift.

The commands and samples were implemented with reference to the book [Turtle Geometry](https://direct.mit.edu/books/book/4663/Turtle-GeometryThe-Computer-as-a-Medium-for). In that book you will also  find a lot of interesting  samples.


## Example Usage

```swift
import TurtleGeometryKit

// Teach the turtle a new command
extension Turtle {
    @discardableResult
    func doodle() -> Self {
        forward(100).right(90)
        forward(100).right(90)
        forward(50).right(90)
        forward(50).right(90)
        forward(100).right(90)
        forward(25).right(90)
        forward(25).right(90)
        forward(50)
        return self
    }
}

// Let the turtle draw on an 800 × 800 canvas, starting in the middle
let drawing = Turtle.draw { 🐢 in
    for _ in 1...4 {
        🐢.doodle()
    }
}
```

### Result

<img src="https://github.com/tkausch/TurtleGeometry/blob/master/Docs/images/Sample.png" width="300" />

### Using a drawing

A `Drawing` is a plain value holding the canvas and every line the turtle drew, in order.

* `drawing.image` renders it as a `UIImage` (iOS, tvOS) or `NSImage` (macOS).
* `drawing.pngData()` renders it as PNG data, for saving to a file.
* `DrawingView(drawing)` shows it in SwiftUI; `DrawingView(drawing, animationDuration: 5)` lets the lines appear one by one.
* In an Xcode playground the drawing shows up as a picture.

To change the canvas size or background, pass a canvas: `Turtle.draw(on: Canvas(size: Vec2D(400, 300), color: .white)) { … }`.

`TurtleRunner().run { 🐢 in … }` still works and returns the image directly.

## Samples

The `TurtleSamples` command line tool renders the samples from the [Turtle Geometry](https://direct.mit.edu/books/book/4663/Turtle-GeometryThe-Computer-as-a-Medium-for) book to PNG files. It needs only the Swift toolchain, no Xcode.

```sh
swift run TurtleSamples                        # all samples to ./SampleOutput
swift run TurtleSamples list                   # list the samples
swift run TurtleSamples render flower sun --open
swift run TurtleSamples -o ~/Desktop/turtle --scale 1
swift run TurtleSamples --help
```

| Option | Meaning |
| --- | --- |
| `-o`, `--output <dir>` | Output directory, `SampleOutput` by default |
| `--scale <n>` | Pixel scale from 1 to 8, default 2 (1600 × 1600 pixels) |
| `--open` | Open the images when done (macOS) |

The samples are part of the library, in `Sources/TurtleGeometryKit/Samples`, one file per chapter: `Introduction`, `Procedures`, `Circles` and `Polygons`. Apps using the library can show them too: `Samples.all` lists every sample, and `Samples.named("flower")?.draw()` returns its `Drawing`. To add a sample, write a function returning a `Drawing` and add it to the chapter's `samples` list.

## Integrate Library with Swift Package Manager

In Xcode select `File ▸ Add Package Dependencies…` and enter this repository URL: `https://github.com/tkausch/TurtleGeometry`

Or add it to your `Package.swift`:

```swift
.package(url: "https://github.com/tkausch/TurtleGeometry", branch: "master")
```

and add the library to your target:

```swift
.product(name: "TurtleGeometryKit", package: "TurtleGeometry")
```

## Requirements

* Swift 6 (Xcode 16 or later)
* iOS 13, macOS 10.15, tvOS 13 or watchOS 6 or later
* `DrawingView` needs iOS 15, macOS 12, tvOS 15 or watchOS 8

## Remaining Work

* carthage support 
* cocoa  pods support
* ipad playground support

## License

Turtle Geometry is released under the GPL-3.0 license. See LICENSE for details.
