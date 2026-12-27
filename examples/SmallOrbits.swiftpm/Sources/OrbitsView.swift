import SwiftUI

/// The day as a solar system: a planet for each habit, a sun that grows with what is done.
struct OrbitsView: View {
    let habits: [Habit]
    let done: Set<Int>
    @State private var start = Date()

    var body: some View {
        GeometryReader { room in
            let side = min(room.size.width, room.size.height)
            TimelineView(.animation) { time in
                let seconds = time.date.timeIntervalSince(start)
                ZStack {
                    ForEach(habits) { habit in
                        let radius = side * (0.19 + 0.082 * CGFloat(habit.id))
                        let turn = Angle.degrees(habit.angle + habit.speed * seconds)
                        Circle()
                            .stroke(Color.primary.opacity(0.13), lineWidth: 1)
                            .frame(width: radius * 2, height: radius * 2)
                        Planet(color: habit.color, isLit: done.contains(habit.id), size: habit.size * side / 340)
                            .offset(x: radius * cos(turn.radians), y: radius * sin(turn.radians))
                    }
                    sun(side: side)
                }
                .frame(width: room.size.width, height: room.size.height)
            }
        }
    }

    private func sun(side: CGFloat) -> some View {
        let part = Double(done.count) / Double(max(habits.count, 1))
        return ZStack {
            Circle()
                .fill(RadialGradient(
                    colors: [Color(red: 1, green: 0.87, blue: 0.6), Color(red: 1, green: 0.52, blue: 0.36)],
                    center: .topLeading, startRadius: 0, endRadius: side * 0.24
                ))
                .shadow(color: Color(red: 1, green: 0.6, blue: 0.35).opacity(0.25 + 0.6 * part), radius: side * 0.09)
            Text("\(done.count)/\(habits.count)")
                .font(.system(size: side * 0.066, weight: .bold, design: .rounded))
                .foregroundStyle(Color(red: 0.32, green: 0.12, blue: 0.1))
        }
        .frame(width: side * 0.22, height: side * 0.22)
        .scaleEffect(0.86 + 0.2 * part)
    }
}

struct Planet: View {
    let color: Color
    let isLit: Bool
    let size: CGFloat

    var body: some View {
        ZStack {
            Circle().fill(Color(white: 0.45))
            Circle().fill(color).opacity(isLit ? 1 : 0)
            Circle().fill(LinearGradient(
                colors: [.white.opacity(0.45), .clear, .black.opacity(0.4)],
                startPoint: .topLeading, endPoint: .bottomTrailing
            ))
        }
        .frame(width: size, height: size)
        .shadow(color: color.opacity(isLit ? 0.9 : 0), radius: size * 0.55)
        .scaleEffect(isLit ? 1.12 : 0.9)
    }
}
