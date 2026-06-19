import Foundation
import Observation

// Day 3: real implementation posts to the Supabase Edge Function `craving-coach`,
// which holds the only Anthropic secret. The app never sees the API key.
// Day 1: returns warm, on-tone canned replies so the chat UI is fully navigable.

struct CoachMessage: Identifiable, Hashable {
    enum Role { case user, coach }
    let id = UUID()
    let role: Role
    let text: String
}

@Observable
final class CoachService {
    // v2/Day3: inject SupabaseConfig (function URL + anon key) here.

    /// Day 1 mock. Day 3 swaps this for a URLSession POST to the edge function.
    func reply(to message: String, why: String, trigger: String?, intensity: Int) async -> String {
        try? await Task.sleep(for: .milliseconds(700)) // feel of a real round-trip
        let canned = [
            "That urge is real, and it's also temporary. Cravings peak and fade inside a few minutes. Right now, stand up and get a glass of water — slow sips.",
            "You're noticing it instead of acting on it. That's the whole game. Try the 4-7-8 breath: in for 4, hold 7, out for 8, twice.",
            "Makes sense it's loud right now. Remember why you started. Step outside for 60 seconds and feel the air — it'll be quieter when you come back."
        ]
        return canned.randomElement() ?? canned[0]
    }

    /// Offline / error fallback copy, in the app's voice.
    static let offlineReply =
        "Can't reach the coach right now — try the 4-7-8 breath: in 4, hold 7, out 8. The urge will pass."
}
