import SwiftUI

struct HomeView: View {
    @Environment(Day.self) private var day

    var body: some View {
        NavigationStack {
            GeometryReader { room in
                let wide = room.size.width > room.size.height
                let layout = wide ? AnyLayout(HStackLayout(spacing: 24)) : AnyLayout(VStackLayout(spacing: 20))
                layout {
                    VStack(spacing: 4) {
                        header
                        OrbitsView(habits: day.habits, done: day.done)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                    VStack(spacing: 10) {
                        ForEach(day.habits) { habit in
                            HabitRow(habit: habit)
                        }
                    }
                    .frame(maxWidth: 460)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .frame(width: room.size.width, height: room.size.height)
            }
            .background(Sky())
            .navigationDestination(for: Habit.self) { PlanetView(habit: $0) }
        }
        .tint(.primary)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text("Small Orbits")
                .font(.system(.largeTitle, design: .rounded, weight: .bold))
            Text(day.done.count == day.habits.count ? "Every planet is lit." : "Light every planet before midnight.")
                .font(.system(.subheadline, design: .rounded))
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

/// Night, or dawn in the light appearance.
struct Sky: View {
    @Environment(\.colorScheme) private var scheme

    var body: some View {
        LinearGradient(
            colors: scheme == .dark
                ? [Color(red: 0.03, green: 0.04, blue: 0.12), Color(red: 0.12, green: 0.08, blue: 0.27)]
                : [Color(red: 0.99, green: 0.93, blue: 0.88), Color(red: 0.89, green: 0.87, blue: 1.0)],
            startPoint: .top, endPoint: .bottom
        )
        .ignoresSafeArea()
    }
}

struct HabitRow: View {
    @Environment(Day.self) private var day
    let habit: Habit

    private var isDone: Bool { day.done.contains(habit.id) }

    var body: some View {
        HStack(spacing: 14) {
            NavigationLink(value: habit) {
                HStack(spacing: 14) {
                    Image(systemName: habit.symbol)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(isDone ? habit.color : .secondary)
                        .frame(width: 28)
                    VStack(alignment: .leading, spacing: 1) {
                        Text(habit.name)
                            .font(.system(.headline, design: .rounded))
                        Text(habit.goal)
                            .font(.system(.footnote, design: .rounded))
                            .foregroundStyle(.primary.opacity(0.7))
                    }
                    Spacer()
                }
                .frame(minHeight: 48)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            Button {
                withAnimation(.spring(duration: 0.5, bounce: 0.35)) { day.toggle(habit) }
            } label: {
                ZStack {
                    Circle().strokeBorder(isDone ? habit.color : Color.primary.opacity(0.25), lineWidth: 2)
                    Circle().fill(habit.color).padding(5).scaleEffect(isDone ? 1 : 0.01)
                }
                .frame(width: 30, height: 30)
                .frame(width: 48, height: 48)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(isDone ? "Undo \(habit.name)" : "Done: \(habit.name)")
        }
        .padding(.leading, 16)
        .padding(.trailing, 8)
        .padding(.vertical, 6)
        .background(.primary.opacity(0.06), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}
