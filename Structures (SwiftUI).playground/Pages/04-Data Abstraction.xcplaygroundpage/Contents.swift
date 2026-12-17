import SwiftUI
import PlaygroundSupport

/*:
# 🧩 Data Abstraction
Structs make code that works with related data **simpler**.\
Do the same job two ways and feel the difference. 💪

 ### Round 1: 🗂 Parallel arrays
 - callout(Exercise ✍️): Finish `songInformation`.
 */
/*:
 1. Add parameters inside the `( )`: `title: String, artist: String, duration: Int`
 2. Change `return "❓ Not written yet"` to return a description, like\
 `"Maybe" by Brenda and the Del-chords, duration 200 seconds`
 3. Delete the opening and closing block comment marker lines around the loop.
 */
/*:
 - callout(Tip 💡): `\"` puts a quote mark inside a string. `show()` works like `print()`, and also puts the line on the live view. 📻
 */
let songTitles = ["Ooh yeah", "Maybe", "No, no, no", "Makin' up your mind"]
let artists = ["Brenda and the Del-chords", "Brenda and the Del-chords", "Fizz", "Boom!"]
let durations = [90, 200, 150, 440]

func songInformation(/* supply parameters here */) -> String {
    /* Return a string describing the song,
     e.g. "\"Maybe\" by Brenda and the Del-chords, duration 200 seconds"
     */
    return "❓ Not written yet"
}

/*
for i in 0 ... songTitles.count - 1 {
    show(songInformation(title: songTitles[i], artist: artists[i], duration: durations[i]))
}
*/

/*:
 - callout(Error? 🛑): *Extra arguments at positions #1, #2, #3 in call* means `songInformation` doesn’t have its parameters yet.

 🤔 This code breaks easily:
 - 🙈 Add a song but forget one array? 💥
 - ⭐️ Add star ratings in a new array but forget to update `songInformation`? 💥
 - 🤯 Track **thirty** facts about each song? Imagine that parameter list!

 ---
 ### Round 2: 🎵 The `Song` struct
 */
struct Song {
    let title: String
    let artist: String
    let duration: Int
}
/*:
 - callout(Exercise ✍️): Do the same job with `Song`:
 */
/*:
 1. 📚 Make an array of `Song` instances (all four songs)
 2. ✍️ Declare `songInformation` with **one** parameter: a `Song`
 3. 🔁 Write a `for`...`in` loop that calls `show()` for each song
 */
/* Create the array of songs here */

/* Declare the songInformation function here */

/* Write a for...in loop here */



PlaygroundPage.current.setLiveView(
    NowPlayingList("📻 Song Info")
        .padding()
        .frame(width: 520, height: 560)
)
/*:
 - Note: When both rounds work, you’ll see **8** lines on the radio: 4 from arrays, 4 from structs. 📻

 ⭐️ With `Song`, star ratings are just one new property: `let starRating: Int`.
 - 🛎 The initializer warns you about any song that’s missing a rating.
 - 🔧 `songInformation` is easy to change.
 - 🔁 The loop doesn’t change at all!

[Previous](@previous)  |  page 4 of 10  |  [Next: Mutability](@next)
 */
