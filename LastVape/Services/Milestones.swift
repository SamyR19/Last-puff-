import Foundation

// Thin convenience layer over Milestone for the views. Pure functions only.
enum Milestones {
    static func unlocked(elapsed: TimeInterval) -> [Milestone] {
        Milestone.all.filter { $0.isUnlocked(elapsed: elapsed) }
    }

    static func next(elapsed: TimeInterval) -> Milestone? {
        Milestone.next(elapsed: elapsed)
    }

    static func unlockedCount(elapsed: TimeInterval) -> Int {
        unlocked(elapsed: elapsed).count
    }
}
