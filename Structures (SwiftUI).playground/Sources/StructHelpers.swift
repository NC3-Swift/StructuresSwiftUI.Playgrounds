// Shared SwiftUI building blocks for the pages in this playground.
// Students don't need to read this file. The pages use these views
// like LEGO bricks, so the code on each page stays short and readable.
//
// The pages declare their own Song and Rectangle structs, so these views
// take plain values (String, Int, Bool) instead. Passing song.title,
// song.duration and so on is good practice with dot notation, too!

import SwiftUI

// MARK: - Little helpers

/// 150 becomes "2:30".
func clock(_ seconds: Int) -> String {
    let total = max(seconds, 0)
    let secs = total % 60
    return "\(total / 60):" + (secs < 10 ? "0\(secs)" : "\(secs)")
}

let artPalette: [Color] = [.pink, .orange, .purple, .blue, .teal, .green, .indigo, .red]

/// The same text always gets the same color.
func artColor(_ text: String) -> Color {
    var total = 0
    for scalar in text.unicodeScalars {
        total += Int(scalar.value)
    }
    return artPalette[total % artPalette.count]
}

/// A small colored label, like a name tag.
struct Pill: View {
    let text: String
    let color: Color

    var body: some View {
        Text(text)
            .font(.caption.monospaced().bold())
            .foregroundStyle(.white)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(color.gradient, in: Capsule())
    }
}

/// A made-up album cover. The color comes from the song title.
struct AlbumArt: View {
    let title: String
    let size: CGFloat

    var body: some View {
        let color = artColor(title)
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.18)
                .fill(LinearGradient(colors: [color, color.opacity(0.55)],
                                     startPoint: .topLeading,
                                     endPoint: .bottomTrailing))
            Circle()
                .stroke(Color.white.opacity(0.35), lineWidth: size * 0.04)
                .frame(width: size * 0.62, height: size * 0.62)
            Text("🎵")
                .font(.system(size: size * 0.38))
        }
        .frame(width: size, height: size)
        .shadow(radius: 6, y: 3)
    }
}

/// Five stars, filled up to the rating.
struct Stars: View {
    let rating: Int

    var body: some View {
        VStack(spacing: 4) {
            HStack(spacing: 6) {
                ForEach(0..<5, id: \.self) { index in
                    Image(systemName: index < rating ? "star.fill" : "star")
                        .font(.system(size: 30))
                        .foregroundStyle(index < rating ? Color.yellow : Color.gray.opacity(0.5))
                }
            }
            Text("rating: \(rating)")
                .font(.headline.monospaced())
            if rating > 5 {
                Text("🤯 \(rating) stars?! The most is 5.")
                    .font(.callout)
                    .foregroundStyle(.red)
            }
            if rating < 0 {
                Text("🙃 Less than zero stars?")
                    .font(.callout)
                    .foregroundStyle(.red)
            }
        }
    }
}

// MARK: - 🗂 Parallel arrays

/// Shows three arrays side by side and highlights one index in all of them.
public struct ParallelArrays: View {
    let titles: [String]
    let artists: [String]
    let durations: [Int]
    let pick: Int

    public init(titles: [String], artists: [String], durations: [Int], pick: Int) {
        self.titles = titles
        self.artists = artists
        self.durations = durations
        self.pick = pick
    }

    public var body: some View {
        let rows = max(titles.count, artists.count, durations.count)
        let lengthsMatch = titles.count == artists.count && artists.count == durations.count
        let pickIsComplete = pick >= 0 && pick < titles.count && pick < artists.count && pick < durations.count

        return VStack(spacing: 10) {
            Text("🗂 Three Parallel Arrays")
                .font(.title)
                .bold()
            HStack(spacing: 6) {
                Text("#")
                    .frame(width: 22)
                header("songTitles", .purple)
                header("artists", .blue)
                header("durations", .teal)
            }
            ForEach(0..<rows, id: \.self) { index in
                HStack(spacing: 6) {
                    Text("\(index)")
                        .font(.caption.monospaced())
                        .foregroundStyle(.secondary)
                        .frame(width: 22)
                    cell(index < titles.count ? titles[index] : nil, .purple, index == pick)
                    cell(index < artists.count ? artists[index] : nil, .blue, index == pick)
                    cell(index < durations.count ? "\(durations[index])" : nil, .teal, index == pick)
                }
            }
            if !lengthsMatch {
                Text("⚠️ The arrays have different lengths!\nsongTitles: \(titles.count)   artists: \(artists.count)   durations: \(durations.count)")
                    .font(.callout.bold())
                    .multilineTextAlignment(.center)
                    .padding(10)
                    .frame(maxWidth: .infinity)
                    .background(Color.red.opacity(0.15), in: RoundedRectangle(cornerRadius: 10))
            }
            Spacer()
            VStack(spacing: 6) {
                Text("🧩 Song \(pick), glued back together")
                    .font(.headline)
                if pickIsComplete {
                    Text("\"\(titles[pick])\" by \(artists[pick]), \(durations[pick])s")
                        .font(.title3)
                        .multilineTextAlignment(.center)
                } else {
                    Text("💥 Song \(pick) isn't in every array!")
                        .font(.title3)
                        .foregroundStyle(.red)
                }
            }
            .padding(12)
            .frame(maxWidth: .infinity)
            .background(Color.orange.opacity(0.15), in: RoundedRectangle(cornerRadius: 14))
        }
    }

    func header(_ name: String, _ color: Color) -> some View {
        Text(name)
            .font(.caption.monospaced().bold())
            .foregroundStyle(color)
            .frame(maxWidth: .infinity)
    }

    func cell(_ text: String?, _ color: Color, _ highlighted: Bool) -> some View {
        let fill: Color = highlighted ? color.opacity(0.3) : (text == nil ? Color.red.opacity(0.18) : Color.gray.opacity(0.1))
        return Text(text ?? "❓ missing")
            .font(.system(.callout, design: .monospaced))
            .lineLimit(1)
            .minimumScaleFactor(0.6)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .background(fill, in: RoundedRectangle(cornerRadius: 8))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(highlighted ? color : Color.clear, lineWidth: 2))
    }
}

// MARK: - 🎧 Song card

/// A music player card for one song.
/// - rating: shows stars (Mutability page)
/// - timeLabel: shows a formatted time (Computed Properties page)
/// - extras: more lines of text under the player
public struct SongCard: View {
    let title: String
    let artist: String
    let duration: Int
    let rating: Int?
    let timeLabel: String?
    let extras: [String]

    public init(title: String, artist: String, duration: Int, rating: Int? = nil, timeLabel: String? = nil, extras: [String] = []) {
        self.title = title
        self.artist = artist
        self.duration = duration
        self.rating = rating
        self.timeLabel = timeLabel
        self.extras = extras
    }

    public var body: some View {
        VStack(spacing: 12) {
            AlbumArt(title: title, size: 160)
            Text(title)
                .font(.title)
                .bold()
                .multilineTextAlignment(.center)
            Text(artist)
                .font(.title3)
                .foregroundStyle(.secondary)
            VStack(spacing: 4) {
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(Color.gray.opacity(0.25))
                        Capsule()
                            .fill(artColor(title).gradient)
                            .frame(width: geometry.size.width * 0.35)
                    }
                }
                .frame(height: 8)
                HStack {
                    Text("0:00")
                    Spacer()
                    Text(clock(duration))
                }
                .font(.caption.monospaced())
                .foregroundStyle(.secondary)
            }
            Text("⏮   ▶️   ⏭")
                .font(.title2)
            if let timeLabel = timeLabel {
                HStack(spacing: 8) {
                    Pill(text: "formattedDuration", color: .orange)
                    Text(timeLabel)
                        .font(.system(.title2, design: .monospaced))
                        .bold()
                }
            } else {
                HStack(spacing: 8) {
                    Pill(text: "duration", color: .teal)
                    Text("\(duration) seconds")
                        .font(.headline.monospaced())
                }
            }
            if let rating = rating {
                Stars(rating: rating)
            }
            ForEach(Array(extras.enumerated()), id: \.offset) { _, line in
                Text(line)
                    .font(.callout)
                    .multilineTextAlignment(.center)
                    .padding(8)
                    .frame(maxWidth: .infinity)
                    .background(Color.purple.opacity(0.12), in: RoundedRectangle(cornerRadius: 10))
            }
            Spacer(minLength: 0)
        }
        .padding(20)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(artColor(title).opacity(0.08), in: RoundedRectangle(cornerRadius: 24))
    }
}

// MARK: - 🔍 Property inspector

/// Shows instance.property → value for each property.
/// names and values line up: names[0] goes with values[0], and so on.
public struct PropertyInspector: View {
    let instanceName: String
    let typeName: String
    let names: [String]
    let values: [String]

    public init(instanceName: String, typeName: String, names: [String], values: [String]) {
        self.instanceName = instanceName
        self.typeName = typeName
        self.names = names
        self.values = values
    }

    public var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                Text("🔍")
                    .font(.system(size: 44))
                VStack(alignment: .leading) {
                    Text(instanceName)
                        .font(.title.monospaced())
                        .bold()
                    Text("an instance of \(typeName)")
                        .foregroundStyle(.secondary)
                }
                Spacer()
            }
            ForEach(0..<min(names.count, values.count), id: \.self) { index in
                HStack(spacing: 0) {
                    Text(instanceName)
                        .foregroundStyle(.orange)
                    Text(".")
                    Text(names[index])
                        .foregroundStyle(.blue)
                    Spacer()
                    Text("➜  ")
                        .foregroundStyle(.secondary)
                    Text(values[index])
                        .bold()
                        .lineLimit(1)
                        .minimumScaleFactor(0.6)
                }
                .font(.system(.title3, design: .monospaced))
                .padding(12)
                .background(Color.blue.opacity(0.1), in: RoundedRectangle(cornerRadius: 12))
            }
            Spacer()
            VStack(spacing: 4) {
                Text("❌  \(typeName).\(names.first ?? "title")")
                    .font(.system(.title3, design: .monospaced))
                    .bold()
                Text("The type is only a blueprint. It has no values of its own.")
                    .font(.callout)
                    .multilineTextAlignment(.center)
            }
            .padding(12)
            .frame(maxWidth: .infinity)
            .background(Color.red.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
        }
    }
}

// MARK: - 📻 show()

/// Remembers every line that show() has shown on this page.
public enum Screen {
    nonisolated(unsafe) public static var lines: [String] = []
}

/// Works just like print(): it prints the text to the console.
/// It also puts the text on the NowPlayingList screen.
public func show(_ text: String) {
    print(text)
    if Screen.lines.count < 300 {
        Screen.lines.append(text)
    }
}

/// A list of every line passed to show(), like a radio's playlist screen.
public struct NowPlayingList: View {
    let title: String
    let lines: [String]

    public init(_ title: String = "📻 Now Playing") {
        self.title = title
        self.lines = Screen.lines
    }

    public var body: some View {
        VStack(spacing: 10) {
            Text(title)
                .font(.largeTitle)
                .bold()
            if lines.isEmpty {
                Spacer()
                Text("📭")
                    .font(.system(size: 80))
                Text("Nothing to show yet.")
                    .font(.title2)
                    .bold()
                Text("Call show() inside your loop!")
                    .foregroundStyle(.secondary)
                Spacer()
            } else {
                ScrollView {
                    VStack(spacing: 6) {
                        ForEach(Array(lines.enumerated()), id: \.offset) { index, line in
                            HStack(spacing: 10) {
                                Text("\(index + 1)")
                                    .font(.headline.monospaced())
                                    .foregroundStyle(.white)
                                    .frame(width: 30, height: 30)
                                    .background(artColor(line).gradient, in: Circle())
                                Text(line)
                                    .font(.title3)
                                Spacer()
                            }
                            .padding(10)
                            .background(artColor(line).opacity(0.12), in: RoundedRectangle(cornerRadius: 10))
                        }
                    }
                }
            }
        }
    }
}

// MARK: - 📐 Rectangle showdown

/// Draws two rectangles to scale, shows their areas,
/// and shows the answer (true or false) that your code gave.
public struct RectangleRace: View {
    let firstName: String
    let firstWidth: Int
    let firstHeight: Int
    let secondName: String
    let secondWidth: Int
    let secondHeight: Int
    let call: String
    let answer: Bool

    public init(firstName: String = "rectangle", firstWidth: Int, firstHeight: Int,
                secondName: String = "anotherRectangle", secondWidth: Int, secondHeight: Int,
                call: String, answer: Bool) {
        self.firstName = firstName
        self.firstWidth = firstWidth
        self.firstHeight = firstHeight
        self.secondName = secondName
        self.secondWidth = secondWidth
        self.secondHeight = secondHeight
        self.call = call
        self.answer = answer
    }

    public var body: some View {
        let firstArea = firstWidth * firstHeight
        let secondArea = secondWidth * secondHeight
        let biggest = max(firstWidth, firstHeight, secondWidth, secondHeight, 1)
        let scale = 170.0 / Double(biggest)
        let truth = firstArea > secondArea

        return VStack(spacing: 12) {
            Text("📐 Rectangle Showdown")
                .font(.title)
                .bold()
            HStack(alignment: .bottom, spacing: 20) {
                box(firstName, firstWidth, firstHeight, firstArea, firstArea > secondArea, .orange, scale)
                box(secondName, secondWidth, secondHeight, secondArea, secondArea > firstArea, .blue, scale)
            }
            .frame(height: 290, alignment: .bottom)
            if firstArea == secondArea {
                Text("🤝 Same area: it's a tie!")
                    .font(.headline)
            }
            Text(call)
                .font(.system(.body, design: .monospaced))
                .bold()
                .lineLimit(1)
                .minimumScaleFactor(0.5)
                .padding(10)
                .frame(maxWidth: .infinity)
                .background(Color.gray.opacity(0.15), in: RoundedRectangle(cornerRadius: 10))
            Text("⬇️")
            Text(answer ? "true ✅" : "false ❌")
                .font(.system(size: 34, weight: .heavy, design: .rounded))
                .foregroundStyle(.white)
                .padding(.horizontal, 24)
                .padding(.vertical, 8)
                .background((answer ? Color.green : Color.red).gradient, in: Capsule())
            if answer != truth {
                Text("🤔 The pictures say \(truth ? "true" : "false"). Check the math!")
                    .font(.callout.bold())
                    .foregroundStyle(.red)
            }
        }
    }

    func box(_ name: String, _ width: Int, _ height: Int, _ area: Int, _ winner: Bool, _ color: Color, _ scale: Double) -> some View {
        VStack(spacing: 6) {
            Text(winner ? "🏆" : " ")
                .font(.largeTitle)
            RoundedRectangle(cornerRadius: 4)
                .fill(color.gradient)
                .frame(width: max(CGFloat(Double(width) * scale), 2),
                       height: max(CGFloat(Double(height) * scale), 2))
            Text(name)
                .font(.headline.monospaced())
                .lineLimit(1)
                .minimumScaleFactor(0.6)
            Text("\(width) × \(height) = \(area)")
                .font(.callout.monospaced())
                .foregroundStyle(.secondary)
        }
        .frame(width: 190)
    }
}

// MARK: - 🏆 Longest song

/// A trophy screen for the longest song.
public struct LongestSong: View {
    let title: String
    let artist: String
    let duration: Int

    public init(title: String, artist: String, duration: Int) {
        self.title = title
        self.artist = artist
        self.duration = duration
    }

    public var body: some View {
        VStack(spacing: 14) {
            Text("🏆")
                .font(.system(size: 90))
            Text("Longest Song")
                .font(.largeTitle)
                .bold()
            AlbumArt(title: title, size: 130)
            Text(title)
                .font(.title)
                .bold()
                .multilineTextAlignment(.center)
            Text(artist)
                .font(.title3)
                .foregroundStyle(.secondary)
            Text("⏱ \(clock(duration))")
                .font(.system(.title, design: .monospaced))
                .bold()
            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.yellow.opacity(0.12), in: RoundedRectangle(cornerRadius: 24))
    }
}

// MARK: - 📐 Blueprint

/// Shows a struct design (the blueprint) and one instance made from it.
public struct Blueprint: View {
    let typeName: String
    let properties: [String]
    let methods: [String]
    let instanceName: String
    let values: [String]

    public init(typeName: String, properties: [String], methods: [String] = [], instanceName: String = "", values: [String] = []) {
        self.typeName = typeName
        self.properties = properties
        self.methods = methods
        self.instanceName = instanceName
        self.values = values
    }

    public var body: some View {
        VStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 8) {
                Text("📐 struct \(typeName)")
                    .font(.title2.monospaced())
                    .bold()
                if !properties.isEmpty {
                    Text("Properties")
                        .font(.headline)
                        .foregroundStyle(Color.white.opacity(0.75))
                }
                ForEach(Array(properties.enumerated()), id: \.offset) { _, property in
                    Text("• \(property)")
                        .font(.body.monospaced())
                }
                if !methods.isEmpty {
                    Text("Methods")
                        .font(.headline)
                        .foregroundStyle(Color.white.opacity(0.75))
                        .padding(.top, 4)
                }
                ForEach(Array(methods.enumerated()), id: \.offset) { _, method in
                    Text("⚙️ \(method)")
                        .font(.body.monospaced())
                }
            }
            .foregroundStyle(.white)
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.blue.gradient, in: RoundedRectangle(cornerRadius: 16))

            if !instanceName.isEmpty {
                Text("⬇️ makes an instance")
                    .font(.headline)
                VStack(alignment: .leading, spacing: 8) {
                    Text("🧸 \(instanceName)")
                        .font(.title2.monospaced())
                        .bold()
                    ForEach(Array(values.enumerated()), id: \.offset) { _, value in
                        Text(value)
                            .font(.body.monospaced())
                    }
                }
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.orange.opacity(0.15), in: RoundedRectangle(cornerRadius: 16))
                .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.orange, lineWidth: 2))
            }
            Spacer(minLength: 0)
        }
    }
}
