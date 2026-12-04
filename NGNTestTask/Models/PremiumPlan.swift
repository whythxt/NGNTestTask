import Foundation

enum PremiumPlan: String, CaseIterable, Identifiable {
    case yearly, monthly

    var id: String { self.rawValue }
    var title: String { self.rawValue.capitalized }

    var badge: String? {
        switch self {
        case .yearly:
            "Best value"

        case .monthly:
            nil
        }
    }

    var description: String {
        switch self {
        case .yearly:
            "$10.83 / month | Save 30%"

        case .monthly:
            "7-day free trial, then billed monthly"
        }
    }

    var price: String {
        switch self {
        case .yearly:
            "$129.99"

        case .monthly:
            "$14.99"
        }
    }
}
