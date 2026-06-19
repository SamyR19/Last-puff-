import SwiftUI

struct HomeView: View {
    @Environment(AppState.self) private var app
    var goToCoach: () -> Void
    var goToCheckIn: () -> Void

    var body: some View {
        NavigationStack {
            ZStack {
                AppBackground()

                ScrollView {
                    VStack(spacing: Theme.Space.l) {
                        // The hero. Calm everything around it.
                        CounterView(quitAt: app.quitAt, ringProgress: ringProgress)
                            .padding(.top, Theme.Space.m)

                        // Craving CTA — the single boldest action below the counter.
                        Button(action: goToCoach) {
                            HStack(spacing: Theme.Space.s) {
                                Image(systemName: "hand.raised.fill")
                                Text("Craving right now?")
                            }
                            .font(.bodyMed)
                            .foregroundStyle(Theme.Palette.deepwater)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, Theme.Space.m)
                            .background(Capsule().fill(Theme.Palette.breath))
                        }
                        .buttonStyle(.plain)
                        .padding(.horizontal, Theme.Space.l)

                        // Money + next milestone.
                        HStack(spacing: Theme.Space.m) {
                            StatCard(label: "Money saved",
                                     value: Money.string(app.moneySaved()),
                                     footnote: "\(Money.whole(app.costPerDay))/day back",
                                     symbol: "banknote.fill",
                                     accent: Theme.Palette.dawn)
                            StatCard(label: "Streak",
                                     value: "\(app.cleanStreakDays)d",
                                     footnote: "personal best",
                                     symbol: "flame.fill")
                        }
                        .padding(.horizontal, Theme.Space.l)

                        nextMilestoneCard
                            .padding(.horizontal, Theme.Space.l)

                        // Why anchor.
                        if !app.why.isEmpty {
                            VStack(alignment: .leading, spacing: Theme.Space.s) {
                                Text("Your why").captionStyle()
                                Text("“\(app.why)”")
                                    .font(.headline)
                                    .foregroundStyle(Theme.Palette.mist)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(Theme.Space.l)
                            .glassCard()
                            .padding(.horizontal, Theme.Space.l)
                        }
                    }
                    .padding(.bottom, Theme.Space.xl)
                }
            }
            .navigationTitle("LastVape")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var ringProgress: Double {
        let elapsed = app.elapsed()
        guard let next = Milestones.next(elapsed: elapsed) else { return 1 }
        return next.progress(elapsed: elapsed)
    }

    @ViewBuilder
    private var nextMilestoneCard: some View {
        let elapsed = app.elapsed()
        if let next = Milestones.next(elapsed: elapsed) {
            HStack(spacing: Theme.Space.m) {
                ZStack {
                    Circle().fill(Theme.Palette.breath.opacity(0.16)).frame(width: 48, height: 48)
                    Image(systemName: next.symbol)
                        .foregroundStyle(Theme.Palette.breath)
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text("Next milestone").captionStyle()
                    Text(next.title)
                        .font(.headline)
                        .foregroundStyle(Theme.Palette.mist)
                    Text(next.detail)
                        .font(.caption)
                        .foregroundStyle(Theme.Palette.fog)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: 0)
            }
            .padding(Theme.Space.m)
            .glassCard()
        } else {
            HStack(spacing: Theme.Space.m) {
                Image(systemName: "sparkles").foregroundStyle(Theme.Palette.dawn)
                Text("Every milestone unlocked. You're rewriting the baseline.")
                    .font(.bodyText)
                    .foregroundStyle(Theme.Palette.mist)
            }
            .padding(Theme.Space.m)
            .glassCard()
        }
    }
}
