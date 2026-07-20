import SwiftUI

/// "Sunrise" splash screen.
///
/// Timeline (1.5s total):
///   0.0–0.2s  thin curved horizon line fades in near the bottom third
///   0.2–0.8s  golden sun rises from behind the horizon (ease-out, ~65% visible)
///   0.5–1.0s  soft glow expands (scale 0.9 → 1.1, opacity easing down);
///             background brightens very slightly
///   0.8–1.3s  logo fades in above the sun while drifting up ~10pt
///   1.3–1.5s  brief hold, then `onFinished` fires so the parent can
///             cross-fade to the home screen
struct SunriseSplashView: View {
    var onFinished: () -> Void = {}

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var horizonVisible = false
    @State private var sunRisen = false
    @State private var glowVisible = false
    @State private var glowExpanded = false
    @State private var brightened = false
    @State private var logoVisible = false

    private let sunDiameter: CGFloat = 120
    private let horizonRatio: CGFloat = 0.66   // horizon sits at the bottom third
    private let horizonLift: CGFloat = 22      // gentle curve height

    var body: some View {
        GeometryReader { geo in
            let width = geo.size.width
            let horizonY = geo.size.height * horizonRatio
            let apexY = horizonY - horizonLift / 2
            // ~65% of the sun ends up above the horizon
            let sunRestY = apexY - sunDiameter * 0.15
            let sunHiddenY = apexY + sunDiameter / 2 + 12

            ZStack {
                (brightened ? Palette.backgroundBright : Palette.background)
                    .ignoresSafeArea()

                // Glow and sun live behind the horizon line, clipped to the sky.
                ZStack {
                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [Palette.glow, Palette.glow.opacity(0)],
                                center: .center,
                                startRadius: 0,
                                endRadius: sunDiameter * 1.3
                            )
                        )
                        .frame(width: sunDiameter * 2.6, height: sunDiameter * 2.6)
                        .scaleEffect(glowExpanded ? 1.1 : 0.9)
                        .opacity(glowExpanded ? 0.5 : 0.85)
                        .opacity(glowVisible ? 1 : 0)
                        .position(x: width / 2, y: sunRestY)

                    Circle()
                        .fill(Palette.sun)
                        .frame(width: sunDiameter, height: sunDiameter)
                        .position(x: width / 2, y: sunRisen ? sunRestY : sunHiddenY)
                }
                .clipShape(SkyShape(horizonY: horizonY, lift: horizonLift))

                HorizonShape(horizonY: horizonY, lift: horizonLift)
                    .stroke(Palette.horizon, style: StrokeStyle(lineWidth: 2, lineCap: .round))
                    .opacity(horizonVisible ? 1 : 0)

                Text("sunrise")
                    .font(.system(size: 28, weight: .semibold, design: .rounded))
                    .kerning(1.5)
                    .foregroundStyle(Palette.logo)
                    .position(x: width / 2, y: apexY - 140)
                    .offset(y: logoVisible ? 0 : 10)
                    .opacity(logoVisible ? 1 : 0)
            }
        }
        .onAppear(perform: runSequence)
    }

    private func runSequence() {
        guard !reduceMotion else {
            horizonVisible = true
            sunRisen = true
            glowVisible = true
            glowExpanded = true
            brightened = true
            logoVisible = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) { onFinished() }
            return
        }

        withAnimation(.easeOut(duration: 0.2)) {
            horizonVisible = true
        }
        withAnimation(.easeOut(duration: 0.6).delay(0.2)) {
            sunRisen = true
        }
        withAnimation(.easeOut(duration: 0.2).delay(0.5)) {
            glowVisible = true
        }
        withAnimation(.easeOut(duration: 0.5).delay(0.5)) {
            glowExpanded = true
            brightened = true
        }
        withAnimation(.easeOut(duration: 0.5).delay(0.8)) {
            logoVisible = true
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { onFinished() }
    }
}

/// The sky region above the curved horizon — used to clip the sun and glow.
private struct SkyShape: Shape {
    var horizonY: CGFloat
    var lift: CGFloat

    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.minX, y: horizonY))
        path.addQuadCurve(
            to: CGPoint(x: rect.maxX, y: horizonY),
            control: CGPoint(x: rect.midX, y: horizonY - lift)
        )
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.closeSubpath()
        return path
    }
}

/// The horizon itself: a single gentle curve.
private struct HorizonShape: Shape {
    var horizonY: CGFloat
    var lift: CGFloat

    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: horizonY))
        path.addQuadCurve(
            to: CGPoint(x: rect.maxX, y: horizonY),
            control: CGPoint(x: rect.midX, y: horizonY - lift)
        )
        return path
    }
}

enum Palette {
    static let background = Color(red: 0.980, green: 0.973, blue: 0.953)        // #FAF8F3
    static let backgroundBright = Color(red: 0.992, green: 0.988, blue: 0.973)  // #FDFCF8
    static let sun = Color(red: 1.0, green: 0.784, blue: 0.341)                 // #FFC857
    static let glow = Color(red: 1.0, green: 0.914, blue: 0.722).opacity(0.55)  // pale yellow
    static let horizon = Color(red: 0.906, green: 0.875, blue: 0.808)           // #E7DFCE
    static let logo = Color(red: 0.180, green: 0.173, blue: 0.157)              // #2E2C28
}

#Preview {
    SunriseSplashView()
}
