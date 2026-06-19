import SwiftUI

/// How much it's costing — money/day + puffs/day. Feeds the projection.
struct UsageView: View {
    @Bindable var draft: OnboardingDraft

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Space.l) {
            QuestionTitle(symbol: "dollarsign.circle.fill",
                          title: "How much were you vaping?",
                          subtitle: "Rough is fine. This powers your savings counter.")

            // Cost per day
            VStack(alignment: .leading, spacing: Theme.Space.s) {
                HStack {
                    Text("Spend per day").captionStyle()
                    Spacer()
                    Text(Money.string(draft.costPerDay, fractionDigits: 0))
                        .font(.headline)
                        .foregroundStyle(Theme.Palette.breath)
                }
                Slider(value: $draft.costPerDay, in: 1...30, step: 1)
                    .tint(Theme.Palette.breath)
                Text("≈ \(Money.whole(draft.costPerDay * 365)) a year")
                    .font(.caption)
                    .foregroundStyle(Theme.Palette.fog)
            }
            .padding(Theme.Space.m)
            .glassCard()

            // Puffs per day
            VStack(alignment: .leading, spacing: Theme.Space.s) {
                HStack {
                    Text("Puffs per day").captionStyle()
                    Spacer()
                    Text("\(draft.puffsPerDay)")
                        .font(.headline)
                        .foregroundStyle(Theme.Palette.breath)
                }
                Slider(value: Binding(
                    get: { Double(draft.puffsPerDay) },
                    set: { draft.puffsPerDay = Int($0) }
                ), in: 20...600, step: 10)
                .tint(Theme.Palette.breath)
                Text("No judgment here. Just a baseline to beat.")
                    .font(.caption)
                    .foregroundStyle(Theme.Palette.fog)
            }
            .padding(Theme.Space.m)
            .glassCard()
        }
    }
}
