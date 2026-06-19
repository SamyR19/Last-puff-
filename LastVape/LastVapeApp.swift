import SwiftUI

@main
struct LastVapeApp: App {
    // One source of truth for the whole app. Day 1: starts with mock data.
    @State private var app = AppState.mock

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(app)
                .preferredColorScheme(.dark) // the deep-water palette is dark by design
                .tint(Theme.Palette.breath)
        }
    }
}

struct RootView: View {
    @Environment(AppState.self) private var app

    var body: some View {
        Group {
            if app.hasOnboarded {
                MainTabView()
                    .transition(.opacity)
            } else {
                OnboardingFlow()
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.35), value: app.hasOnboarded)
    }
}
