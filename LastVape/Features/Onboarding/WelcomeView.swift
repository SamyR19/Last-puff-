import SwiftUI

/// First screen. Card-grid hero (inspired by the "Unleash your potential" layout)
/// reworked into a calm wall of wins, then a single confident CTA.
struct WelcomeView: View {
    let onStart: () -> Void
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var float = false

    private enum WinCard: Identifiable {
        case stat(value: String, label: String, color: Color)
        case symbol(String, Color)
        var id: String {
            switch self {
            case .stat(let v, _, _): return v
            case .symbol(let s, _): return s
            }
        }
    }

    private let cards: [WinCard] = [
        .stat(value: "$3,200", label: "saved / yr", color: Theme.Palette.breath),
        .symbol("lungs.fill", Theme.Palette.dawn),
        .stat(value: "9 days", label: "clean", color: Theme.Palette.mist),
        .symbol("heart.fill", Theme.Palette.breath),
        .stat(value: "better\nsleep", label: "", color: Theme.Palette.dawn),
        .symbol("wind", Theme.Palette.breath)
    ]

    var body: some View {
        VStack(spacing: 0) {
            Spacer(minLength: Theme.Space.l)

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: Theme.Space.m), count: 3),
                      spacing: Theme.Space.m) {
                ForEach(Array(cards.enumerated()), id: \.offset) { idx, card in
                    welcomeCard(card)
                        .offset(y: float ? (idx % 2 == 0 ? -6 : 6) : 0)
                        .animation(
                            reduceMotion ? nil :
                                .easeInOut(duration: 3).repeatForever(autoreverses: true).delay(Double(idx) * 0.15),
                            value: float
                        )
                }
            }
            .padding(.horizontal, Theme.Space.l)

            Spacer()

            VStack(alignment: .leading, spacing: Theme.Space.s) {
                Text("Your last puff\nstarts here.")
                    .font(.system(size: 40, weight: .bold, design: .rounded))
                    .foregroundStyle(Theme.Palette.mist)
                    .fixedSize(horizontal: false, vertical: true)

                Text("Quit vaping for good — with a coach in your pocket and proof you're winning, every second.")
                    .font(.bodyText)
                    .foregroundStyle(Theme.Palette.fog)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, Theme.Space.l)
            .padding(.bottom, Theme.Space.l)

            VStack(spacing: Theme.Space.s) {
                PrimaryButton(title: "Get started", systemImage: "arrow.right") { onStart() }
                Text("Takes about a minute. No account needed.")
                    .font(.caption)
                    .foregroundStyle(Theme.Palette.fog)
            }
            .padding(.horizontal, Theme.Space.l)
            .padding(.bottom, Theme.Space.m)
        }
        .onAppear { float = true }
    }

    @ViewBuilder
    private func welcomeCard(_ card: WinCard) -> some View {
        VStack(spacing: Theme.Space.xs) {
            switch card {
            case .symbol(let name, let color):
                Image(systemName: name)
                    .font(.system(size: 30, weight: .semibold))
                    .foregroundStyle(color)
            case .stat(let value, let label, let color):
                Text(value)
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundStyle(color)
                    .multilineTextAlignment(.center)
                if !label.isEmpty {
                    Text(label)
                        .font(.caption)
                        .foregroundStyle(Theme.Palette.fog)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 96)
        .glassCard()
    }
}
