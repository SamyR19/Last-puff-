import SwiftUI

// MARK: - Liquid Glass
// Uses the real iOS 26 Liquid Glass API (`.glassEffect`) when available, and
// falls back to a material on iOS 17–25 so the app still builds and looks right
// on the full deployment range. Keep all glass usage flowing through these
// helpers so the fallback stays in one place.

extension View {
    /// Frosted Liquid Glass surface clipped to `shape`. Used for cards, chips,
    /// floating bars — the calm, quiet chrome around the signature counter.
    @ViewBuilder
    func liquidGlass<S: Shape>(in shape: S, tint: Color? = nil) -> some View {
        if #available(iOS 26.0, *) {
            if let tint {
                self.glassEffect(.regular.tint(tint.opacity(0.18)).interactive(), in: shape)
            } else {
                self.glassEffect(.regular, in: shape)
            }
        } else {
            self
                .background(.ultraThinMaterial, in: shape)
                .overlay(shape.fill(tint?.opacity(0.10) ?? .clear))
                .overlay(shape.stroke(Color.white.opacity(0.08), lineWidth: 0.5))
        }
    }

    /// Convenience for the common rounded-rect card.
    func glassCard() -> some View {
        liquidGlass(in: RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous))
    }

    /// Convenience for capsule chrome (buttons, chips, the floating tab bar).
    func glassCapsule(tint: Color? = nil) -> some View {
        liquidGlass(in: Capsule(), tint: tint)
    }
}

/// Wraps glass elements so they can blend/morph together on iOS 26. No-op
/// container on earlier OSes.
struct GlassGroup<Content: View>: View {
    @ViewBuilder var content: Content
    var body: some View {
        if #available(iOS 26.0, *) {
            GlassEffectContainer { content }
        } else {
            content
        }
    }
}
