import SwiftUI
import PlaygroundSupport

/*:
# 🏗 Exercise: Your Own Structure
Think of a real-world thing. A 👟 `TrainingShoe` might have:
 - 📏 a `size` that’s an `Int`
 - 🏷 a `brandName` that’s a `String`
 - 📅 a `releaseDate` that’s a `Date`
 */
/*:
 - callout(Exercise ✍️): **Step 1: Describe it.** 🗒\
 Pick another real-world object. In a comment, list its properties and some actions it can do, in plain English.
 */
// Add your English-language description of the type here. Make sure to add // before each line of your comment description.

/*:
 - callout(Exercise ✍️): **Step 2: Build it.** 🧱\
 Write a `struct` with your properties and methods.
 */
/*:
 - 🔒 Mark each property `let` or `var`: is it allowed to change?
 - 💬 Not sure how to write a method’s body? Describe it in a comment.
 - 🧸 A property with a custom type? Make an empty **placeholder** type, like `Shoelaces` in the example below.
 */
/*:
 - callout(Error? 🛑): *Cannot assign to property: 'self' is immutable* means a method is trying to change a property. Structs have special rules for that. Add `mutating`: `mutating func myMethodThatChangesAProperty()`
 */
// Add your own struct here:


/*:
 - callout(Exercise ✍️): **Step 3: Make one.** 🏭\
 Use your struct to make a new instance of your type.
 */


/*:
 - callout(Exercise ✍️): **Step 4: Show it off.** 🎨\
 Change the `Blueprint` at the bottom of the page to describe **your** struct and instance.

 ---
 ### 👟 Example: a placeholder type in action
 */
// Placeholder type
struct Shoelaces {

}

struct TrainingShoe {
    let size: Int
    var isTied: Bool
    var laces: Shoelaces

    func squeak() {
        // Make a loud noise like rubber squealing on a gym floor
    }

    func warnAboutLaces() {
        // If laces are untied, print a reminder to tie them
    }
}

// Create an instance of the placeholder type
let newLaces = Shoelaces()

// Use the instance of the placeholder type to create an instance of your new type
let newShoe = TrainingShoe(size: 39, isTied: true, laces: newLaces)

PlaygroundPage.current.setLiveView(
    Blueprint(typeName: "TrainingShoe",
              properties: ["let size: Int", "var isTied: Bool", "var laces: Shoelaces"],
              methods: ["squeak()", "warnAboutLaces()"],
              instanceName: "newShoe",
              values: ["size: \(newShoe.size)", "isTied: \(newShoe.isTied)", "laces: Shoelaces()"])
        .padding()
        .frame(width: 420, height: 560)
)
/*:
  _Copyright © 2023 Apple Inc._
 
 _Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:_
 
 _The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software._
 
 _THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE._
 
[Previous](@previous)  |  page 10 of 10
 */
