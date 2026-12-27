import SwiftUI

/// A small thing to do every day. It is a planet: dark until it is done.
struct Habit: Identifiable, Hashable {
    let id: Int
    let name: String
    let goal: String
    let symbol: String
    let color: Color
    /// Where its orbit starts, and how fast it turns, in degrees and degrees per second.
    let angle: Double
    let speed: Double
    let size: CGFloat
    let week: [Bool]
}

@Observable
final class Day {
    let habits: [Habit] = [
        Habit(id: 0, name: "Water", goal: "8 glasses", symbol: "drop.fill", color: Color(red: 0.27, green: 0.78, blue: 1.0),
              angle: 210, speed: 14, size: 22, week: [true, true, false, true, true, true]),
        Habit(id: 1, name: "Read", goal: "10 pages", symbol: "book.fill", color: Color(red: 1.0, green: 0.74, blue: 0.27),
              angle: 330, speed: -10, size: 28, week: [true, false, true, true, true, true]),
        Habit(id: 2, name: "Walk", goal: "20 minutes", symbol: "figure.walk", color: Color(red: 0.33, green: 0.88, blue: 0.58),
              angle: 95, speed: 8, size: 24, week: [false, true, true, false, true, true]),
        Habit(id: 3, name: "Sleep", goal: "Before 11 pm", symbol: "moon.fill", color: Color(red: 0.71, green: 0.55, blue: 1.0),
              angle: 250, speed: -6, size: 32, week: [true, true, true, true, false, true]),
    ]
    var done: Set<Int> = [0]

    func toggle(_ habit: Habit) {
        if done.contains(habit.id) { done.remove(habit.id) } else { done.insert(habit.id) }
    }
}
