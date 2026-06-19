import SwiftUI

/// A glass stat card: caption label, big rounded number, optional footnote.
struct StatCard: View {
    let label: String
    let value: String
    var footnote: String? = nil
    var symbol: String? = nil
    var accent: Color = Theme.Palette.breath

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Space.s) {
            HStack(spacing: Theme.Space.xs) {
                if let symbol {
                    Image(systemName: symbol)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(accent)
                }
                Text(label)
                    .captionStyle()
            }

            Text(value)
                .font(.statNumber)
                .foregroundStyle(Theme.Palette.mist)

            if let footnote {
                Text(footnote)
                    .font(.caption)
                    .foregroundStyle(Theme.Palette.fog)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Theme.Space.m)
        .glassCard()
    }
}
