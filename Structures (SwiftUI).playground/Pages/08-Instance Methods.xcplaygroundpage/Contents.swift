import SwiftUI
import PlaygroundSupport

/*:
# 🛠 Instance Methods
A **method** is a function that lives **inside** a type. You’ve called lots of them already!
 - 🏠 Declare it inside the struct’s `{ }`, just like a function.
 - 🎯 Inside, use `width` and `height` directly. No dot needed.
 */
struct Rectangle {
    let width: Int
    let height: Int

    func isBiggerThan(_ rectangle: Rectangle) -> Bool {
        let areaOne = width * height
        let areaTwo = rectangle.width * rectangle.height
        return areaOne > areaTwo
    }
}
/*:
 📞 Call it with the instance, a dot, then the method:

 ![rectangle.isBiggerThan(otherRectangle) with the instance, dot, method and argument labeled](method-call.png)
 */
let rectangle = Rectangle(width: 10, height: 10)
let otherRectangle = Rectangle(width: 10, height: 20)

rectangle.isBiggerThan(otherRectangle)
otherRectangle.isBiggerThan(rectangle)

PlaygroundPage.current.setLiveView(
    RectangleRace(firstWidth: rectangle.width, firstHeight: rectangle.height,
                  secondName: "otherRectangle",
                  secondWidth: otherRectangle.width, secondHeight: otherRectangle.height,
                  call: "rectangle.isBiggerThan(otherRectangle)",
                  answer: rectangle.isBiggerThan(otherRectangle))
        .padding()
        .frame(width: 460, height: 560)
)
/*:
 - Experiment: On a new line, type `rectangle.` and look at autocompletion. There’s `isBiggerThan`! 🔍

 - callout(Exercise ✍️): Simplify `isBiggerThan`:
 */
/*:
 1. Add a computed property named `area` to `Rectangle`.
 2. Use `area` inside `isBiggerThan()`. 💡 `rectangle.area` is the other one’s area.
 */
/*:
 - Note: Refactor > Rename doesn’t work in this playground. Rename each use manually here; Refactor > Rename is available in Xcode projects.

 ---
 ### 🎵 Back to songs
 - callout(Exercise ✍️): Add an `isLongerThan` method to `Song`.
 */
/*:
 1. 📋 Paste your computed properties from page 6 as a start.
 2. ✍️ Add the new method: `func isLongerThan(_ song: Song) -> Bool`
 3. 🔁 Use a loop to find the longest song in `songs`, and print it.
 4. 🏆 Delete the opening and closing block comment marker lines at the bottom to crown the winner!
 */
/*:
 - callout(Tip 💡): Make `var longestSong = songs[0]`. Then check every song: is it longer than `longestSong`? If so, it’s the new `longestSong`.
 */
struct Song {
    let title: String
    let artist: String
    let duration: Int

    /* Code from page 6 here, plus the new method */
}

let songs = [
    Song(title: "Ooh yeah", artist: "Brenda and the Del-chords", duration: 90),
    Song(title: "Maybe", artist: "Brenda and the Del-chords", duration: 200),
    Song(title: "No, no, no", artist: "Fizz", duration: 150),
    Song(title: "Makin' up your mind", artist: "Boom!", duration: 440)
]



/*
PlaygroundPage.current.setLiveView(
    LongestSong(title: longestSong.title, artist: longestSong.artist, duration: longestSong.duration)
        .padding()
        .frame(width: 420, height: 560)
)
*/
/*:
 - Note: Methods, like computed properties, keep the details **inside** the type. Code that uses it just asks. 🧩

[Previous](@previous)  |  page 8 of 10  |  [Next: Wrapping Up](@next)
 */
