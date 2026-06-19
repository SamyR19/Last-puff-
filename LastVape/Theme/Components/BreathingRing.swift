import SwiftUI

/// The signature. A soft ring that slowly scales 1.0 → 1.04 and back on a
/// repeating ~4s ease-in-out — it literally breathes. Respects reduce-motion.
struct BreathingRing: View {
    var progress: Double = 0.62   // how far to the next milestone (0...1)
    var size: CGFloat = 300

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var breathing = false

    var body: some View {
        ZStack {
            // Ambient glow that breathes with the ring.
            Circle()
                .fill(
                    RadialGradient(
                        colors: [Theme.Palette.breath.opacity(0.28), .clear],
                        center: .center,
                        startRadius: 0,
                        endRadius: size * 0.7
                    )
                )
                .scaleEffect(breathing ? 1.06 : 0.94)
                .blur(radius: 24)

            // Track.
            Circle()
                .stroke(Theme.Palette.mist.opacity(0.08), lineWidth: 10)

            // Progress toward the next milestone.
            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    AngularGradient(
                        colors: [Theme.Palette.breath, Theme.Palette.dawn.opacity(0.9), Theme.Palette.breath],
                        center: .center
                    ),
                    style: StrokeStyle(lineWidth: 10, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .shadow(color: Theme.Palette.breath.opacity(0.5), radius: 8)
        }
        .frame(width: size, height: size)
        .scaleEffect(breathing ? 1.04 : 1.0)
        .onAppear {
            guard !reduceMotion else { return }
            withAnimation(.easeInOut(duration: 4).repeatForever(autoreverses: true)) {
                breathing = true
            }
        }
    }
}
