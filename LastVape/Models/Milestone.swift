import Foundation

struct Milestone: Identifiable, Hashable {
    var id: String { title }
    let title: String
    let detail: String        // the recovery fact, plain and warm
    let unlocksAfter: TimeInterval  // seconds since quit
    let symbol: String        // SF Symbol name

    func isUnlocked(elapsed: TimeInterval) -> Bool {
        elapsed >= unlocksAfter
    }

    func progress(elapsed: TimeInterval) -> Double {
        guard unlocksAfter > 0 else { return 1 }
        return min(1, max(0, elapsed / unlocksAfter))
    }
}

extension Milestone {
    // The health-recovery timeline. Facts stay plain and encouraging, never clinical.
    static let all: [Milestone] = [
        .init(title: "20 minutes",
              detail: "Your heart rate and blood pressure start to settle back down.",
              unlocksAfter: 20 * 60,
              symbol: "heart.fill"),
        .init(title: "8 hours",
              detail: "Nicotine in your blood drops by half. The fog starts lifting.",
              unlocksAfter: 8 * 3600,
              symbol: "wind"),
        .init(title: "24 hours",
              detail: "Carbon monoxide clears out. Your heart's already thanking you.",
              unlocksAfter: 24 * 3600,
              symbol: "sun.max.fill"),
        .init(title: "72 hours",
              detail: "Breathing feels easier and your energy starts coming back.",
              unlocksAfter: 72 * 3600,
              symbol: "lungs.fill"),
        .init(title: "1 week",
              detail: "Taste and smell sharpen up. Cravings get noticeably quieter.",
              unlocksAfter: 7 * 24 * 3600,
              symbol: "leaf.fill"),
        .init(title: "1 month",
              detail: "Lung function is climbing. This is the new normal now.",
              unlocksAfter: 30 * 24 * 3600,
              symbol: "sparkles")
    ]

    /// Next locked milestone given elapsed time (nil if everything's unlocked).
    static func next(elapsed: TimeInterval) -> Milestone? {
        all.first { !$0.isUnlocked(elapsed: elapsed) }
    }
}
