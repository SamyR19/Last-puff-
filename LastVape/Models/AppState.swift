import Foundation
import Observation

@Observable
final class AppState: Codable {
    // MARK: Core user data
    var hasOnboarded: Bool
    var quitAt: Date
    var why: String
    var costPerDay: Double      // dollars/day spent on vaping
    var puffsPerDay: Int
    var triggers: [String]
    var checkIns: [CheckIn]

    // MARK: Coach usage (free tier: 3/day)
    var coachUsesToday: Int
    var coachUsesDate: Date
    var isPro: Bool

    init(hasOnboarded: Bool = false,
         quitAt: Date = .now,
         why: String = "",
         costPerDay: Double = 0,
         puffsPerDay: Int = 0,
         triggers: [String] = [],
         checkIns: [CheckIn] = [],
         coachUsesToday: Int = 0,
         coachUsesDate: Date = .now,
         isPro: Bool = false) {
        self.hasOnboarded = hasOnboarded
        self.quitAt = quitAt
        self.why = why
        self.costPerDay = costPerDay
        self.puffsPerDay = puffsPerDay
        self.triggers = triggers
        self.checkIns = checkIns
        self.coachUsesToday = coachUsesToday
        self.coachUsesDate = coachUsesDate
        self.isPro = isPro
    }

    // MARK: - Derived values (live)
    func elapsed(now: Date = .now) -> TimeInterval {
        max(0, now.timeIntervalSince(quitAt))
    }

    func moneySaved(now: Date = .now) -> Double {
        costPerDay * (elapsed(now: now) / 86_400)
    }

    var freeCoachUsesRemaining: Int {
        max(0, 3 - coachUsesToday)
    }

    /// Current clean streak in whole days based on check-ins (Day 2 wires this for real).
    var cleanStreakDays: Int {
        Int(elapsed() / 86_400)
    }

    // MARK: - Codable (Day 2 persistence target)
    enum CodingKeys: String, CodingKey {
        case hasOnboarded, quitAt, why, costPerDay, puffsPerDay, triggers
        case checkIns, coachUsesToday, coachUsesDate, isPro
    }

    convenience init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(
            hasOnboarded: try c.decode(Bool.self, forKey: .hasOnboarded),
            quitAt: try c.decode(Date.self, forKey: .quitAt),
            why: try c.decode(String.self, forKey: .why),
            costPerDay: try c.decode(Double.self, forKey: .costPerDay),
            puffsPerDay: try c.decode(Int.self, forKey: .puffsPerDay),
            triggers: try c.decode([String].self, forKey: .triggers),
            checkIns: try c.decode([CheckIn].self, forKey: .checkIns),
            coachUsesToday: try c.decode(Int.self, forKey: .coachUsesToday),
            coachUsesDate: try c.decode(Date.self, forKey: .coachUsesDate),
            isPro: try c.decode(Bool.self, forKey: .isPro)
        )
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(hasOnboarded, forKey: .hasOnboarded)
        try c.encode(quitAt, forKey: .quitAt)
        try c.encode(why, forKey: .why)
        try c.encode(costPerDay, forKey: .costPerDay)
        try c.encode(puffsPerDay, forKey: .puffsPerDay)
        try c.encode(triggers, forKey: .triggers)
        try c.encode(checkIns, forKey: .checkIns)
        try c.encode(coachUsesToday, forKey: .coachUsesToday)
        try c.encode(coachUsesDate, forKey: .coachUsesDate)
        try c.encode(isPro, forKey: .isPro)
    }
}

// MARK: - Mock data (Day 1)
extension AppState {
    static var mock: AppState {
        let cal = Calendar.current
        // Quit ~9 days, 6 hours ago so the counter and milestones look alive.
        let quit = Calendar.current.date(byAdding: .hour, value: -222, to: .now) ?? .now

        var checkIns: [CheckIn] = []
        for dayBack in 0..<9 {
            let d = cal.date(byAdding: .day, value: -dayBack, to: .now)!
            checkIns.append(
                CheckIn(date: d,
                        status: .clean,
                        intensity: [2, 4, 3, 5, 2, 1, 4, 3, 6][dayBack],
                        note: nil)
            )
        }

        return AppState(
            hasOnboarded: false, // start at onboarding so the whole flow is reachable
            quitAt: quit,
            why: "I want to run a 5K with my little sister without gasping.",
            costPerDay: 9.0,
            puffsPerDay: 180,
            triggers: ["Stress", "After meals", "With friends"],
            checkIns: checkIns,
            coachUsesToday: 1,
            coachUsesDate: .now,
            isPro: false
        )
    }
}
