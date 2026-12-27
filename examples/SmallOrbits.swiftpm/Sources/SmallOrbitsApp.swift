import SwiftUI

@main
struct SmallOrbitsApp: App {
    @State private var day = Day()

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environment(day)
        }
    }
}
