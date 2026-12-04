import Foundation

struct PaywallAlert: Identifiable, Equatable {
    let id = UUID()
    let title: String
    let message: String
}

extension PaywallAlert {
    static func purchased(_ plan: PremiumPlan) -> PaywallAlert {
        PaywallAlert(
            title: "Welcome to Premium!",
            message: "Your \(plan.title.lowercased()) subscription is now active."
        )
    }

    static let alreadySubscribed = PaywallAlert(
        title: "Already Subscribed",
        message: "You already have an active Premium Bricks subscription."
    )

    static let restored = PaywallAlert(
        title: "Purchases Restored",
        message: "Your Premium Bricks subscription has been restored."
    )

    static let nothingToRestore = PaywallAlert(
        title: "Nothing to Restore",
        message: "We couldn't find any previous purchases for this account."
    )
}
