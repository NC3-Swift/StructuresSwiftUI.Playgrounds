import SwiftUI
import PlaygroundSupport

/*:
# 🧱 Custom Types
You aren’t stuck with Swift’s built-in types. Build **your own** from them!
 - 🧩 A **structure** (`struct` for short) groups values together.
 - 🌈 Unlike an array, the values can be **different types**.
 - 🎁 A `Song` bundles two `String`s and an `Int` into one new type.

 ![struct Song with the keyword, the capitalized type name, and three let properties with types, plus the memberwise initializer call](struct-anatomy.png)
 */
struct Song {
    let title: String
    let artist: String
    let duration: Int
}
/*:
 - callout(Tip 💡): **Types** start with a capital letter: `Song`, `String`, `Int`.\
 **Properties** start lowercase: `title`, `artist`, `duration`.\
 Now you can tell types and values apart at a glance. 👀

 ### 🏭 Make an instance
 - 🎁 Every struct gets a free **memberwise initializer**.
 - 🏷 It has one argument label for each property, in order.
 */
let song = Song(title: "No, no, no", artist: "Fizz", duration: 150)

/*:
 - Experiment: Make your own `Song` here. Type `Song(` and let autocompletion fill in the labels. ✨\
 Then, in the live view code below, change `song` to your song’s name in all three places. 🎧
 */



PlaygroundPage.current.setLiveView(
    SongCard(title: song.title, artist: song.artist, duration: song.duration)
        .padding()
        .frame(width: 420, height: 560)
)
/*:
 - callout(Remember Day 1? 🖼): Your `CustomImage` view was a struct too! It had properties with default values, and you made instances of it. Every SwiftUI view **is** a struct.

[Previous](@previous)  |  page 2 of 10  |  [Next: Struct Properties](@next)
 */
