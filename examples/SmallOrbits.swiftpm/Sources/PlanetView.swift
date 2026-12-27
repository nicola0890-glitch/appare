import SwiftUI

/// One habit up close, with its last seven days.
struct PlanetView: View {
    @Environment(Day.self) private var day
    let habit: Habit

    private var isDone: Bool { day.done.contains(habit.id) }
    private var week: [Bool] { habit.week + [isDone] }
    private var streak: Int { week.reversed().prefix { $0 }.count }

    var body: some View {
        VStack(spacing: 28) {
            Spacer()
            Planet(color: habit.color, isLit: isDone, size: 190)
            VStack(spacing: 4) {
                Text(habit.name)
                    .font(.system(size: 40, weight: .bold, design: .rounded))
                Text(streak == 0 ? "Light it today" : "\(streak) days in a row")
                    .font(.system(.title3, design: .rounded))
                    .foregroundStyle(.secondary)
            }
            HStack(spacing: 12) {
                ForEach(Array(week.enumerated()), id: \.offset) { index, lit in
                    VStack(spacing: 8) {
                        Planet(color: habit.color, isLit: lit, size: 24)
                        Text(["F", "S", "S", "M", "T", "W", "T"][index])
                            .font(.system(.caption, design: .rounded))
                            .foregroundStyle(.secondary)
                    }
                    .frame(width: 32)
                }
            }
            Spacer()
            Button {
                withAnimation(.spring(duration: 0.6, bounce: 0.35)) { day.toggle(habit) }
            } label: {
                Text(isDone ? "Done for today" : "Light it up")
                    .font(.system(.headline, design: .rounded))
                    .frame(maxWidth: 340)
                    .padding(.vertical, 16)
                    .background(habit.color.opacity(isDone ? 0.25 : 1), in: Capsule())
                    .foregroundStyle(isDone ? Color.primary : Color.black.opacity(0.8))
            }
            .buttonStyle(.plain)
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Sky())
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    HomeView()
        .environment(Day())
}
