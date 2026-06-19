import Foundation

enum Money {
    static func string(_ amount: Double, fractionDigits: Int = 2) -> String {
        amount.formatted(.currency(code: Locale.current.currency?.identifier ?? "USD")
            .precision(.fractionLength(fractionDigits)))
    }

    static func whole(_ amount: Double) -> String {
        string(amount, fractionDigits: 0)
    }

    /// Projected savings over `days` at a daily cost.
    static func projected(costPerDay: Double, days: Int) -> Double {
        costPerDay * Double(days)
    }
}
