import TurtleGeometry

//: # Introduction to Turtle Geometry
//: ## Turtle Graphics
//: Imagine that you have control of a little creature called a turtle that exists in a mathematical plane or, better yet, on a computer display screen. The turtle can respond to a few simple commands: `FORWARD` moves the turtle, in the direction it is facing, some number of units. `RIGHT` rotates it in place, clockwise some number of degrees. `BACK` and `LEFT` cause the opposite movements. The number that goes with a command to specify how much to move is called the command's input.
//: In describing the effects of these operations, we say that `FORWARD` and `BACK` change the turtle's position (the point on the plane where the turtle is located); `RIGHT` and `LEFT` change the turtle's heading ( the direction in which the turtle is facing).
//: The turtle can leave a trace of the places it has been: The position changing commands can cause lines to appear on the screen. This is controlled by the commands `PENUP` and `PENDOWN`. When the pen is down the turtle draws lines. The following code illustrates how you can draw on the display screen by steering the turtle with `FORWARD`, `BACK`, `RIGHT`, and `LEFT`.
let funnyThing = TurtleRunner().run() { 🐢 in
    🐢.forward(100).right(90)
    🐢.forward(100).right(90)
    🐢.forward(50).right(90)
    🐢.forward(50).right(90)
    🐢.forward(100).right(90)
    🐢.forward(25).right(90)
    🐢.forward(25).right(90)
    🐢.forward(50)
}

//: The number in parentheses tells the turtle how many units to move or how many degrees to turn.

