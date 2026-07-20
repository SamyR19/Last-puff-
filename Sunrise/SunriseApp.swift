import SwiftUI

@main
struct SunriseApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}

/// Shows the splash once, then cross-fades to the home screen.
struct RootView: View {
    @State private var showingSplash = true

    var body: some View {
        ZStack {
            if showingSplash {
                SunriseSplashView {
                    withAnimation(.easeInOut(duration: 0.35)) {
                        showingSplash = false
                    }
                }
                .transition(.opacity)
            } else {
                HomeView()
                    .transition(.opacity)
            }
        }
    }
}

#Preview {
    RootView()
}
