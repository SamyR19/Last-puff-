import SwiftUI

/// Final onboarding step. Day 1: layout + mock "Start free trial".
/// Day 3: wire RevenueCat (pro entitlement, purchase + restore).
struct PaywallView: View {
    let onFinish: () -> Void
    @State private var plan: Plan = .yearly

    enum Plan: String, CaseIterable, Identifiable {
        case yearly, monthly
        var id: String { rawValue }
        var title: String { self == .yearly ? "Yearly" : "Monthly" }
        var price: String { self == .yearly ? "$29.99 / yr" : "$4.99 / mo" }
        var subtitle: String { self == .yearly ? "7 days free, then $2.50/mo — best value" : "7 days free, cancel anytime" }
        var badge: String? { self == .yearly ? "SAVE 50%" : nil }
    }

    private let perks: [(String, String)] = [
        ("infinity", "Unlimited Craving Coach — no daily cap"),
        ("chart.bar.fill", "Full milestone & health-recovery timeline"),
        ("bell.badge.fill", "Smart check-in reminders"),
        ("heart.fill", "Support an app built to get you free")
    ]

    var body: some View {
        ZStack {
            AppBackground()

            ScrollView {
                VStack(spacing: Theme.Space.l) {
                    // Close (skip) — keep the path reachable without paying.
                    HStack {
                        Spacer()
                        Button { onFinish() } label: {
                            Image(systemName: "xmark")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundStyle(Theme.Palette.fog)
                                .frame(width: 34, height: 34)
                                .glassCircle()
                        }
                        .buttonStyle(.plain)
                    }

                    VStack(spacing: Theme.Space.s) {
                        Image(systemName: "lungs.fill")
                            .font(.system(size: 40))
                            .foregroundStyle(Theme.Palette.breath)
                        Text("Go all-in on quitting")
                            .font(.title)
                            .foregroundStyle(Theme.Palette.mist)
                            .multilineTextAlignment(.center)
                        Text("Free forever covers the basics. Pro gives you the coach whenever the urge hits.")
                            .font(.bodyText)
                            .foregroundStyle(Theme.Palette.fog)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, Theme.Space.s)

                    VStack(alignment: .leading, spacing: Theme.Space.m) {
                        ForEach(perks, id: \.0) { perk in
                            HStack(spacing: Theme.Space.m) {
                                Image(systemName: perk.0)
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundStyle(Theme.Palette.breath)
                                    .frame(width: 28)
                                Text(perk.1)
                                    .font(.bodyText)
                                    .foregroundStyle(Theme.Palette.mist)
                                    .fixedSize(horizontal: false, vertical: true)
                                Spacer(minLength: 0)
                            }
                        }
                    }
                    .padding(Theme.Space.l)
                    .glassCard()

                    VStack(spacing: Theme.Space.s) {
                        ForEach(Plan.allCases) { p in
                            PlanRow(plan: p, selected: plan == p) { plan = p }
                        }
                    }

                    PrimaryButton(title: "Start 7-day free trial") { onFinish() }

                    HStack(spacing: Theme.Space.l) {
                        Button("Restore") { onFinish() }
                        Button("Maybe later") { onFinish() }
                    }
                    .font(.caption)
                    .foregroundStyle(Theme.Palette.fog)

                    Text("Cancel anytime. No charge during the free trial.")
                        .font(.caption)
                        .foregroundStyle(Theme.Palette.fog)
                        .multilineTextAlignment(.center)
                }
                .padding(.horizontal, Theme.Space.l)
                .padding(.bottom, Theme.Space.xl)
            }
        }
    }
}

private struct PlanRow: View {
    let plan: PaywallView.Plan
    let selected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Theme.Space.m) {
                Image(systemName: selected ? "largecircle.fill.circle" : "circle")
                    .foregroundStyle(selected ? Theme.Palette.breath : Theme.Palette.fog)
                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: Theme.Space.s) {
                        Text(plan.title)
                            .font(.headline)
                            .foregroundStyle(Theme.Palette.mist)
                        if let badge = plan.badge {
                            Text(badge)
                                .font(.system(size: 10, weight: .bold))
                                .foregroundStyle(Theme.Palette.deepwater)
                                .padding(.horizontal, 6).padding(.vertical, 3)
                                .background(Capsule().fill(Theme.Palette.dawn))
                        }
                    }
                    Text(plan.subtitle)
                        .font(.caption)
                        .foregroundStyle(Theme.Palette.fog)
                }
                Spacer()
                Text(plan.price)
                    .font(.bodyMed)
                    .foregroundStyle(Theme.Palette.mist)
            }
            .padding(Theme.Space.m)
            .glassCard()
            .overlay(
                RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous)
                    .strokeBorder(selected ? Theme.Palette.breath : .clear, lineWidth: 1.5)
            )
        }
        .buttonStyle(.plain)
    }
}
