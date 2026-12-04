import Foundation

@Observable
final class ContentViewModel {
    var selectedPlan: PremiumPlan = .monthly

    let plans = PremiumPlan.allCases
    let features = PremiumFeature.all

    func select(_ plan: PremiumPlan) {
        selectedPlan = plan
    }

    func startFreeTrial() {
        // TODO: Start the purchase for `selectedPlan`.
    }

    func restorePurchases() {
        // TODO: Restore purchases.
    }

    func openTermsOfUse() {
        // TODO: Open Terms of Use.
    }

    func openPrivacyPolicy() {
        // TODO: Open Privacy Policy.
    }
}
