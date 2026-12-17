import SwiftUI
import PlaygroundSupport

/*:
# 🎶 Modeling Data
Every app works with **data**: information about its little world.
 - 🛒 A shopping app: products, carts, customers, orders
 - 🎧 A music app: tracks, artists, albums, playlists
 - 🎨 A drawing app: pens, brushes, a canvas, shapes
 */
/*:
 - Note: The kinds of data an app works with are called its **model** (or **data model**). Each app has its own.

 ### In this playground you’ll:
 - 🧱 Make your own **types** with `struct`
 - 🏷 Give them **properties**, stored and computed
 - 🔒 Choose what can change with `let` and `var`
 - 🛠 Add **methods**: functions that live inside a type
 - 🏗 Design a struct of your own

 ---
 ### 🎵 Modeling a song
 You know `String`, `Int`, `Double` and `Bool`. How could they describe a **song**?\
 Here’s one try: three arrays that line up.
 */
let songTitles = ["Ooh yeah", "Maybe", "No, no, no", "Makin' up your mind"]
let artists = ["Brenda and the Del-chords", "Brenda and the Del-chords", "Fizz", "Boom!"]
let durations = [90, 200, 150, 440]
let song3 = "\(songTitles[2]) by \(artists[2]), duration \(durations[2])s"

PlaygroundPage.current.setLiveView(
    ParallelArrays(titles: songTitles, artists: artists, durations: durations, pick: 2)
        .padding()
        .frame(width: 520, height: 560)
)
/*:
 🔍 One song lives in **three** arrays, at the **same index**.

 - Experiment: Delete `"Boom!"` from `artists` and run the page. Look at the live view. 😬 Then put it back.

 🤔 This gets messy fast:
 - 🔁 How would you loop through a list of *songs*?
 - 📦 How do you pass **one song** into a function?
 - ⭐️ Want star ratings? That’s a **fourth** array to keep in line!

 ![Three parallel arrays with index 2 highlighted in each, next to one Song value that holds a title, an artist and a duration](parallel-arrays.png)

 - callout(Tip 💡): It would be much better to have one `Song`, not a `String`, a `String` and an `Int`. This bigger idea is called **data abstraction**. 🧩

 - Note: Pages with a live view show it after the page runs. Click ▶︎ at the bottom left of the editor.

page 1 of 10  |  [Next: Custom Types](@next)
 */
