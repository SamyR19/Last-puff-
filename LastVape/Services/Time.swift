import Foundation

enum Time {
    /// Breaks an interval into days/hours/minutes/seconds.
    static func components(_ interval: TimeInterval) -> (d: Int, h: Int, m: Int, s: Int) {
        let total = Int(max(0, interval))
        return (total / 86_400,
                (total % 86_400) / 3_600,
                (total % 3_600) / 60,
                total % 60)
    }

    /// "9d 06h 12m 04s" — the hero counter string.
    static func counterString(_ interval: TimeInterval) -> String {
        let c = components(interval)
        return String(format: "%dd %02dh %02dm %02ds", c.d, c.h, c.m, c.s)
    }

    /// Spoken form for accessibility / softer copy.
    static func friendly(_ interval: TimeInterval) -> String {
        let c = components(interval)
        if c.d > 0 { return "\(c.d) day\(c.d == 1 ? "" : "s"), \(c.h) hr" }
        if c.h > 0 { return "\(c.h) hr, \(c.m) min" }
        return "\(c.m) min"
    }

    static func mediumDate(_ date: Date) -> String {
        date.formatted(.dateTime.month(.abbreviated).day().year())
    }
}
