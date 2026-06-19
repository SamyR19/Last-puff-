import SwiftUI

/// The hero. Ticks every second via TimelineView, breathing ring behind it.
/// Shows clean time since `quitAt` as Dd HHh MMm SSs, monospaced so it doesn't jitter.
struct CounterView: View {
    let quitAt: Date
    var ringProgress: Double = 0.62

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { context in
            let elapsed = max(0, context.date.timeIntervalSince(quitAt))
            let c = Time.components(elapsed)

            ZStack {
                BreathingRing(progress: ringProgress, size: 300)

                VStack(spacing: Theme.Space.xs) {
                    Text("Clean for")
                        .font(.caption)
                        .foregroundStyle(Theme.Palette.fog)
                        .textCase(.uppercase)
                        .kerning(0.8)

                    // Days, big. Smaller h/m/s underneath keeps the eye on the win.
                    Text("\(c.d)")
                        .font(.system(size: 76, weight: .bold, design: .rounded).monospacedDigit())
                        .foregroundStyle(Theme.Palette.mist)
                    Text(c.d == 1 ? "day" : "days")
                        .font(.bodyMed)
                        .foregroundStyle(Theme.Palette.fog)

                    Text(String(format: "%02dh %02dm %02ds", c.h, c.m, c.s))
                        .font(.system(size: 22, weight: .medium, design: .rounded).monospacedDigit())
                        .foregroundStyle(Theme.Palette.breath)
                        .padding(.top, Theme.Space.xs)
                }
            }
            .sensoryFeedback(.increase, trigger: c.m) // a gentle tick each minute, not every second
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Clean for \(Time.friendly(elapsed))")
        }
    }
}
