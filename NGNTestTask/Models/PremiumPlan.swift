import Foundation

enum PremiumPlan: String, CaseIterable {
    case yearly, monthly

    var title: String { self.rawValue.capitalized }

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
