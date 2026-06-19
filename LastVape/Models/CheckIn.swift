import Foundation

struct CheckIn: Identifiable, Codable, Hashable {
    enum Status: String, Codable {
        case clean
        case slipped
    }

    var id: UUID = UUID()
    var date: Date
    var status: Status
    var intensity: Int   // craving intensity 0–10
    var note: String?

    var isClean: Bool { status == .clean }
}
