import SwiftUI

struct ProfileView: View {
    @Environment(AppState.self) private var app
    @State private var showRestartConfirm = false

    var body: some View {
        NavigationStack {
            ZStack {
                AppBackground()

                ScrollView {
                    VStack(spacing: Theme.Space.l) {
                        // Why card.
                        VStack(alignment: .leading, spacing: Theme.Space.s) {
                            Text("Your why").captionStyle()
                            Text(app.why.isEmpty ? "Tap to add your reason" : "“\(app.why)”")
                                .font(.headline)
                                .foregroundStyle(Theme.Palette.mist)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(Theme.Space.l)
                        .glassCard()

                        // Facts.
                        VStack(spacing: 0) {
                            infoRow("Quit date", Time.mediumDate(app.quitAt), "calendar")
                            divider
                            infoRow("Daily spend", Money.string(app.costPerDay, fractionDigits: 0), "dollarsign.circle")
                            divider
                            infoRow("Puffs / day", "\(app.puffsPerDay)", "wind")
                            divider
                            infoRow("Triggers", app.triggers.isEmpty ? "—" : app.triggers.joined(separator: ", "), "bolt")
                        }
                        .padding(Theme.Space.m)
                        .glassCard()

                        // Subscription.
                        HStack(spacing: Theme.Space.m) {
                            Image(systemName: app.isPro ? "checkmark.seal.fill" : "sparkles")
                                .foregroundStyle(app.isPro ? Theme.Palette.breath : Theme.Palette.dawn)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(app.isPro ? "LastVape Pro" : "Free plan")
                                    .font(.bodyMed)
                                    .foregroundStyle(Theme.Palette.mist)
                                Text(app.isPro ? "Unlimited coach + full timeline" : "3 coach chats/day")
                                    .font(.caption)
                                    .foregroundStyle(Theme.Palette.fog)
                            }
                            Spacer()
                            if !app.isPro {
                                Text("Upgrade")
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(Theme.Palette.deepwater)
                                    .padding(.horizontal, Theme.Space.m)
                                    .padding(.vertical, Theme.Space.s)
                                    .background(Capsule().fill(Theme.Palette.breath))
                            }
                        }
                        .padding(Theme.Space.m)
                        .glassCard()

                        // Restart.
                        SecondaryButton(title: "Restart my counter", systemImage: "arrow.counterclockwise") {
                            showRestartConfirm = true
                        }

                        Text("LastVape · made to get you free")
                            .font(.caption)
                            .foregroundStyle(Theme.Palette.fog)
                            .padding(.top, Theme.Space.s)
                    }
                    .padding(.horizontal, Theme.Space.l)
                    .padding(.top, Theme.Space.m)
                    .padding(.bottom, Theme.Space.xl)
                }
            }
            .navigationTitle("You")
            .confirmationDialog("Restart your counter?",
                                isPresented: $showRestartConfirm,
                                titleVisibility: .visible) {
                Button("Restart from now", role: .destructive) {
                    withAnimation { app.quitAt = .now }
                }
                Button("Keep my streak", role: .cancel) {}
            } message: {
                Text("This sets your clean time back to zero. Slips happen — that's not failure.")
            }
        }
    }

    private var divider: some View {
        Rectangle().fill(Theme.Palette.mist.opacity(0.06)).frame(height: 1)
    }

    private func infoRow(_ label: String, _ value: String, _ symbol: String) -> some View {
        HStack(spacing: Theme.Space.m) {
            Image(systemName: symbol)
                .font(.system(size: 15))
                .foregroundStyle(Theme.Palette.fog)
                .frame(width: 24)
            Text(label)
                .font(.bodyText)
                .foregroundStyle(Theme.Palette.mist)
            Spacer()
            Text(value)
                .font(.bodyText)
                .foregroundStyle(Theme.Palette.fog)
                .multilineTextAlignment(.trailing)
        }
        .padding(.vertical, Theme.Space.s + 2)
    }
}
