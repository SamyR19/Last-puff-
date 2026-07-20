import SwiftUI

/// Placeholder home screen the splash transitions into.
struct HomeView: View {
    var body: some View {
        ZStack {
            Palette.backgroundBright
                .ignoresSafeArea()

            VStack(spacing: 12) {
                Text("Good morning")
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundStyle(Palette.logo)
                Text("A fresh start, every day.")
                    .font(.system(size: 17, weight: .regular, design: .rounded))
                    .foregroundStyle(Palette.logo.opacity(0.6))
            }
        }
    }
}

#Preview {
    HomeView()
}
