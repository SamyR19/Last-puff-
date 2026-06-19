import SwiftUI

// MARK: - Design tokens
// "Clean air, not a clinic." Calm deep teal base, fresh aqua for actions,
// a warm dawn tone reserved ONLY for wins. Every color/font/spacing in the
// app comes from here — no ad-hoc values.

enum Theme {

    // MARK: Color tokens
    enum Palette {
        static let deepwater = Color(hex: 0x0E2A2B) // app background
        static let surface   = Color(hex: 0x14383A) // cards / sheets
        static let breath    = Color(hex: 0x5EE6C5) // primary accent / actions
        static let dawn      = Color(hex: 0xFFB37B) // milestones & celebration ONLY
        static let mist      = Color(hex: 0xEAF4F2) // primary text
        static let fog       = Color(hex: 0x8FA9A8) // muted text / captions

        // A slightly lifted surface for layering inside cards.
        static let surfaceHigh = Color(hex: 0x1B4648)
    }

    // MARK: Spacing — 8pt grid
    enum Space {
        static let xs: CGFloat = 4
        static let s:  CGFloat = 8
        static let m:  CGFloat = 16
        static let l:  CGFloat = 24
        static let xl: CGFloat = 32
        static let xxl: CGFloat = 48
    }

    // MARK: Radii
    enum Radius {
        static let card: CGFloat = 20
        static let small: CGFloat = 14
    }
}

// MARK: - Color(hex:) init
extension Color {
    init(hex: UInt, alpha: Double = 1.0) {
        self.init(
            .sRGB,
            red:   Double((hex >> 16) & 0xFF) / 255.0,
            green: Double((hex >> 8) & 0xFF) / 255.0,
            blue:  Double(hex & 0xFF) / 255.0,
            opacity: alpha
        )
    }
}

// MARK: - Type scale (SF Pro Rounded for display + counter, SF Pro for body)
extension Font {
    /// The hero counter — monospaced digits stop the numbers jittering as they tick.
    static let counter   = Font.system(size: 56, weight: .semibold, design: .rounded).monospacedDigit()
    static let display   = Font.system(size: 34, weight: .bold, design: .rounded)
    static let title     = Font.system(size: 28, weight: .semibold, design: .rounded)
    static let headline  = Font.system(size: 20, weight: .semibold, design: .rounded)
    static let bodyText  = Font.system(size: 16, weight: .regular)
    static let bodyMed   = Font.system(size: 16, weight: .medium, design: .rounded)
    static let caption   = Font.system(size: 13, weight: .medium)
    static let statNumber = Font.system(size: 26, weight: .semibold, design: .rounded).monospacedDigit()
}

// MARK: - Reusable text styles
extension View {
    func captionStyle() -> some View {
        self.font(.caption)
            .foregroundStyle(Theme.Palette.fog)
            .textCase(.uppercase)
            .kerning(0.6)
    }
}

// MARK: - Background
struct AppBackground: View {
    var body: some View {
        // A barely-there vertical gradient gives depth without leaving the "deep water" base.
        LinearGradient(
            colors: [Theme.Palette.deepwater, Color(hex: 0x0B2122)],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }
}
