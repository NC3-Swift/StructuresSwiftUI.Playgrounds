import SwiftUI
import PlaygroundSupport

/*:
# 🐱 Struct Properties
Your own types work just like the built-in ones.\
Read a property with **dot notation**: `instance.property`
 */
struct Song {
    let title: String
    let artist: String
    let duration: Int
}
let song = Song(title: "No, no, no", artist: "Fizz", duration: 150)

song.title
song.artist
song.duration

PlaygroundPage.current.setLiveView(
    PropertyInspector(instanceName: "song",
                      typeName: "Song",
                      names: ["title", "artist", "duration"],
                      values: ["\"\(song.title)\"", "\"\(song.artist)\"", "\(song.duration)"])
        .padding()
        .frame(width: 460, height: 480)
)
/*:
 ### 📐 Type vs. 🎵 instance
 - 🎵 `song` is an **instance**. It has a real title.
 - 📐 `Song` is the **type**. It only says what every song *has*.

 ![The Song type as a blueprint, with three instances made from it, each with its own values](type-vs-instance.png)

 - 🐱 “A cat has four legs, whiskers, and a tail” is a **description**. You can’t pet it.
 - 😺 An actual cat? You *can* pet it (if it’s in the right mood).
 */
/*:
 - Experiment: Uncomment the line below (delete the `//`) and look at the error.

 - callout(Error? 🛑): *Instance member 'title' cannot be used on type 'Song'* means you asked the blueprint for a value. Ask an instance instead: `song.title`.
 */
//Song.title

/*:
[Previous](@previous)  |  page 3 of 10  |  [Next: Data Abstraction](@next)
 */
