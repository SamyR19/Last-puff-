import SwiftUI

/// The payoff screen — a personalised projection computed from the draft inputs.
struct ProjectionView: View {
    @Bindable var draft: OnboardingDraft

    private let horizonDays = 30

    private var targetDate: Date {
        Calendar.current.date(byAdding: .day, value: horizonDays, to: .now) ?? .now
    }
    private var savings: Double { Money.projected(costPerDay: draft.costPerDay, days: horizonDays) }
    private var puffsAvoided: Int { draft.puffsPerDay * horizonDays }

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Space.l) {
            QuestionTitle(symbol: "chart.line.uptrend.xyaxis",
                          title: "Here's where you're headed.")

            // Hero line.
            VStack(alignment: .leading, spacing: Theme.Space.s) {
                Text("By \(Time.mediumDate(targetDate))")
                    .font(.headline)
                    .foregroundStyle(Theme.Palette.fog)
                Text("you'll have saved")
                    .font(.bodyText)
                    .foregroundStyle(Theme.Palette.fog)
                Text(Money.whole(savings))
                    .font(.system(size: 56, weight: .bold, design: .rounded))
                    .foregroundStyle(Theme.Palette.dawn)
                Text("and be \(horizonDays) days clean.")
                    .font(.headline)
                    .foregroundStyle(Theme.Palette.mist)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(Theme.Space.l)
            .glassCard()

            HStack(spacing: Theme.Space.m) {
                StatCard(label: "Puffs avoided",
                         value: puffsAvoided.formatted(),
                         symbol: "wind")
                StatCard(label: "Year-1 savings",
                         value: Money.whole(draft.costPerDay * 365),
                         symbol: "banknote.fill",
                         accent: Theme.Palette.dawn)
            }

            Text("This isn't a guess — it's just math on what you told us. The counter makes it real the second you start.")
                .font(.bodyText)
                .foregroundStyle(Theme.Palette.fog)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
