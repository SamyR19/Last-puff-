import SwiftUI

struct MilestoneRow: View {
    let milestone: Milestone
    let elapsed: TimeInterval

    private var unlocked: Bool { milestone.isUnlocked(elapsed: elapsed) }

    var body: some View {
        HStack(spacing: Theme.Space.m) {
            ZStack {
                Circle()
                    .fill(unlocked ? Theme.Palette.dawn.opacity(0.18) : Theme.Palette.mist.opacity(0.06))
                    .frame(width: 48, height: 48)
                Image(systemName: unlocked ? milestone.symbol : "lock.fill")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(unlocked ? Theme.Palette.dawn : Theme.Palette.fog)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(milestone.title)
                    .font(.headline)
                    .foregroundStyle(unlocked ? Theme.Palette.mist : Theme.Palette.fog)
                Text(milestone.detail)
                    .font(.bodyText)
                    .foregroundStyle(Theme.Palette.fog)
                    .fixedSize(horizontal: false, vertical: true)

                if !unlocked {
                    ProgressView(value: milestone.progress(elapsed: elapsed))
                        .tint(Theme.Palette.breath)
                        .padding(.top, Theme.Space.xs)
                }
            }

            Spacer(minLength: 0)

            if unlocked {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(Theme.Palette.breath)
            }
        }
        .padding(Theme.Space.m)
        .glassCard()
        .opacity(unlocked ? 1 : 0.85)
    }
}
