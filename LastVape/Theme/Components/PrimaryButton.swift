import SwiftUI

/// Capsule primary action. Buttons say what happens — pass plain, warm labels.
struct PrimaryButton: View {
    let title: String
    var systemImage: String? = nil
    var enabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Theme.Space.s) {
                if let systemImage { Image(systemName: systemImage) }
                Text(title)
            }
            .font(.bodyMed)
            .foregroundStyle(Theme.Palette.deepwater)
            .frame(maxWidth: .infinity)
            .padding(.vertical, Theme.Space.m)
            .background(
                Capsule().fill(enabled ? Theme.Palette.breath : Theme.Palette.fog.opacity(0.4))
            )
        }
        .buttonStyle(.plain)
        .disabled(!enabled)
    }
}

/// Quiet secondary action — glass capsule, mist text.
struct SecondaryButton: View {
    let title: String
    var systemImage: String? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Theme.Space.s) {
                if let systemImage { Image(systemName: systemImage) }
                Text(title)
            }
            .font(.bodyMed)
            .foregroundStyle(Theme.Palette.mist)
            .frame(maxWidth: .infinity)
            .padding(.vertical, Theme.Space.m)
            .glassCapsule()
        }
        .buttonStyle(.plain)
    }
}
