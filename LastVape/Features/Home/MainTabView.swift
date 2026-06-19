import SwiftUI

struct MainTabView: View {
    @State private var selection: Tab = .home

    enum Tab: Hashable { case home, coach, checkin, progress, profile }

    var body: some View {
        TabView(selection: $selection) {
            HomeView(goToCoach: { selection = .coach },
                     goToCheckIn: { selection = .checkin })
                .tabItem { Label("Home", systemImage: "house.fill") }
                .tag(Tab.home)

            CoachView()
                .tabItem { Label("Coach", systemImage: "bubble.left.and.bubble.right.fill") }
                .tag(Tab.coach)

            CheckInView()
                .tabItem { Label("Check-in", systemImage: "checkmark.circle.fill") }
                .tag(Tab.checkin)

            ProgressDashboardView()
                .tabItem { Label("Progress", systemImage: "chart.bar.fill") }
                .tag(Tab.progress)

            ProfileView()
                .tabItem { Label("You", systemImage: "person.fill") }
                .tag(Tab.profile)
        }
        .tint(Theme.Palette.breath)
    }
}
