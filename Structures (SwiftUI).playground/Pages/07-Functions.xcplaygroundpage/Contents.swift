import SwiftUI
import PlaygroundSupport

/*:
# 📐 Structs in Functions
Your types work **anywhere** built-in types do, even as function parameters. 🎁

This struct describes a rectangle:
 */
struct Rectangle {
    let width: Int
    let height: Int
}
//: 🏁 Which rectangle is bigger? This function compares their areas:
func isRectangle(_ rectangle: Rectangle, biggerThan rectangle2: Rectangle) -> Bool {
    let areaOne = rectangle.height * rectangle.width
    let areaTwo = rectangle2.height * rectangle2.width
    return areaOne > areaTwo
}
//: Use it to compare two rectangles:
let rectangle = Rectangle(width: 10, height: 10)
let anotherRectangle = Rectangle(width: 10, height: 30)

isRectangle(rectangle, biggerThan: anotherRectangle)

PlaygroundPage.current.setLiveView(
    RectangleRace(firstWidth: rectangle.width, firstHeight: rectangle.height,
                  secondWidth: anotherRectangle.width, secondHeight: anotherRectangle.height,
                  call: "isRectangle(rectangle, biggerThan: anotherRectangle)",
                  answer: isRectangle(rectangle, biggerThan: anotherRectangle))
        .padding()
        .frame(width: 460, height: 560)
)
/*:
 - Experiment: Change the widths and heights. Can you make `rectangle` win? 🏆

 ### 🤔 It works, but…
 - 😵 The call is long and hard to read.
 - 🌍 The function is available everywhere, but you only need it for rectangles.
 - 🔍 If you don’t know `isRectangle()` exists, autocompletion won’t help you find it.

 Next: put this function **inside** the `Rectangle` type. 🏠

[Previous](@previous)  |  page 7 of 10  |  [Next: Instance Methods](@next)
 */
