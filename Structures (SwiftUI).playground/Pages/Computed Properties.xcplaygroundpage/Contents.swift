import SwiftUI
import PlaygroundSupport

/*:
# 🧮 Computed Properties
`duration` is in seconds. Is 150 seconds long? 🤷 People would rather read `2m 30s`.
 - ❌ Store `minutes` and `seconds` too? Then the values could disagree.
 - ✅ **Compute** the text from `duration` whenever you ask for it.

 ![duration 150 is divided by 60 for minutes and remaindered by 60 for seconds, making the computed text 2m 30s](computed-property.png)
 */
struct Song {
    let title: String
    let artist: String
    let duration: Int

    var formattedDuration: String {
        let minutes = duration / 60
        // The modulus (%) operator gives the remainder
        let seconds = duration % 60
        return "\(minutes)m \(seconds)s"
    }

}
let song = Song(title: "No, no, no", artist: "Fizz", duration: 150)
song.formattedDuration

PlaygroundPage.current.setLiveView(
    SongCard(title: song.title, artist: song.artist, duration: song.duration, timeLabel: song.formattedDuration)
        .padding()
        .frame(width: 420, height: 600)
)
/*:
 ### 🔬 How to write one
 - 🧾 Use `var`: the value depends on other properties.
 - 🏷 Then a name and a type annotation.
 - 📦 Then code in `{ }` that **returns** a value of that type.
 - 🎯 Inside the struct, use `duration` with no dot.
 */
/*:
 - Note: You've used one already! An array's `count` is a computed property.
 */
/*:
 - Experiment: Change the `duration` to `440`. Watch the timer change. ⏱
 */
/*:
 - callout(Exercise ✍️): Add a computed property `formattedTitle` that gives a `String`. For the song above, it's `"No, no, no by Fizz"`.
 */
/*:
 - callout(Exercise ✍️): Rebuild the song information function from page 4 as a computed property named `information`. It can use your other computed properties! Then delete the comment marker lines below (slash-star and star-slash). 🎉
 */
/*
PlaygroundPage.current.setLiveView(
    SongCard(title: song.formattedTitle, artist: song.artist, duration: song.duration,
             timeLabel: song.formattedDuration, extras: [song.information])
        .padding()
        .frame(width: 420, height: 660)
)
*/
/*:
 - callout(Tip 💡): Code that uses `Song` just asks for `song.formattedTitle`. It doesn't need to know *how* it works. That's data abstraction! 🧩 Imagine doing this with three parallel arrays. 😵
 */
/*:
 [Previous](@previous)  |  page 6 of 10  |  [Next: Functions](@next)
 */
