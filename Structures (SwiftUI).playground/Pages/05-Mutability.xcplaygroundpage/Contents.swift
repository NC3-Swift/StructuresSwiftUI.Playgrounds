import SwiftUI
import PlaygroundSupport

/*:
# 🔒 Mutability
Remember: an array made with `let` can’t change. One made with `var` can.\
An array is a kind of struct, so **your** structs work the same way!

 To let a property change, you need **two** things:
 1. ✏️ Declare the property with `var` in the struct.
 2. 📦 Store the instance in a `var`, not a `let`.

 ![A grid: only a var property on a var instance can change. Every other combination cannot.](mutability-grid.png)

 This `Song` has a **mutable** `rating`:
 */
struct Song {
    let title: String
    let artist: String
    let duration: Int
    var rating: Int
}

var song = Song(title: "No, no, no", artist: "Fizz", duration: 150, rating: 0)
song.rating
song.rating = 4
song.rating

PlaygroundPage.current.setLiveView(
    SongCard(title: song.title, artist: song.artist, duration: song.duration, rating: song.rating)
        .padding()
        .frame(width: 420, height: 620)
)
/*:
 - Experiment: Change `var song` to `let song`. What error do you get? 🤔

 - callout(Error? 🛑): *Cannot assign to property: 'song' is a 'let' constant* means the instance is a constant. Change `let` back to `var`.

 - Experiment: Give the song a rating of `7`. ⭐️ What does the player say?

 - Note: The person who **writes** the type picks which properties *can* change.\
 The person who **uses** the type picks whether *this instance* can change.

 - callout(SwiftUI connection 🎨): A view is a struct, so its properties can’t change on their own. That’s why you used `@State`: it gives SwiftUI a value that **can** change.

[Previous](@previous)  |  page 5 of 10  |  [Next: Computed Properties](@next)
 */
