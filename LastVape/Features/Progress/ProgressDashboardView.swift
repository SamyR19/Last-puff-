import SwiftUI

struct ProgressDashboardView: View {
    @Environment(AppState.self) private var app

    var body: some View {
        NavigationStack {
            ZStack {
                AppBackground()

                ScrollView {
                    VStack(spacing: Theme.Space.l) {
                        // Headline stats.
                        HStack(spacing: Theme.Space.m) {
                            StatCard(label: "Days clean",
                                     value: "\(app.cleanStreakDays)",
                                     footnote: "since \(Time.mediumDate(app.quitAt))",
                                     symbol: "calendar")
                            StatCard(label: "Saved",
                                     value: Money.whole(app.moneySaved()),
                                     footnote: "and counting",
                                     symbol: "banknote.fill",
                                     accent: Theme.Palette.dawn)
                        }
                        .padding(.horizontal, Theme.Space.l)

                        HStack(spacing: Theme.Space.m) {
                            StatCard(label: "Puffs avoided",
                                     value: puffsAvoided.formatted(),
                                     symbol: "wind")
                            consistencyCard
                        }
                        .padding(.horizontal, Theme.Space.l)

                        // 30-day grid (calendar-style, like the tracker screenshot).
                        cleanGrid
                            .padding(.horizontal, Theme.Space.l)

                        // Milestone timeline.
                        VStack(alignment: .leading, spacing: Theme.Space.m) {
                            HStack {
                                Text("Recovery timeline").captionStyle()
                                Spacer()
                                Text("\(Milestones.unlockedCount(elapsed: app.elapsed()))/\(Milestone.all.count)")
                                    .font(.caption)
                                    .foregroundStyle(Theme.Palette.fog)
                            }
                            ForEach(Milestone.all) { m in
                                MilestoneRow(milestone: m, elapsed: app.elapsed())
                            }

                            if !app.isPro {
                                proTeaser
                            }
                        }
                        .padding(.horizontal, Theme.Space.l)
                    }
                    .padding(.top, Theme.Space.m)
                    .padding(.bottom, Theme.Space.xl)
                }
            }
            .navigationTitle("Progress")
        }
    }

    private var puffsAvoided: Int {
        Int(app.elapsed() / 86_400 * Double(app.puffsPerDay))
    }

    private var consistencyCard: some View {
        let clean = app.checkIns.filter { $0.isClean }.count
        let total = max(1, app.checkIns.count)
        let pct = Int(Double(clean) / Double(total) * 100)
        return StatCard(label: "Consistency",
                        value: "\(pct)%",
                        footnote: "\(clean)/\(total) days clean",
                        symbol: "chart.pie.fill")
    }

    private var cleanGrid: some View {
        VStack(alignment: .leading, spacing: Theme.Space.s) {
            Text("Last 30 days").captionStyle()
            let columns = Array(repeating: GridItem(.flexible(), spacing: 6), count: 10)
            LazyVGrid(columns: columns, spacing: 6) {
                ForEach(0..<30, id: \.self) { i in
                    RoundedRectangle(cornerRadius: 5, style: .continuous)
                        .fill(cellColor(daysAgo: 29 - i))
                        .aspectRatio(1, contentMode: .fit)
                }
            }
        }
        .padding(Theme.Space.m)
        .glassCard()
    }

    private func cellColor(daysAgo: Int) -> Color {
        let cleanDays = app.cleanStreakDays
        if daysAgo < cleanDays {
            // Fade newer days brighter.
            let t = 1 - Double(daysAgo) / Double(max(1, cleanDays))
            return Theme.Palette.breath.opacity(0.35 + 0.55 * t)
        }
        return Theme.Palette.mist.opacity(0.06)
    }

    private var proTeaser: some View {
        HStack(spacing: Theme.Space.m) {
            Image(systemName: "lock.fill").foregroundStyle(Theme.Palette.dawn)
            VStack(alignment: .leading, spacing: 2) {
                Text("Unlock the full timeline")
                    .font(.bodyMed)
                    .foregroundStyle(Theme.Palette.mist)
                Text("Pro adds long-term milestones and trends.")
                    .font(.caption)
                    .foregroundStyle(Theme.Palette.fog)
            }
            Spacer()
        }
        .padding(Theme.Space.m)
        .glassCard()
    }
}
