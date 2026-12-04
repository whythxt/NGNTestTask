import Foundation

@Observable
final class ContentViewModel {
    var selectedPlan: PremiumPlan = .monthly
    private(set) var isLoading = false
    private(set) var isSubscribed = false
    var alert: PaywallAlert?

    let plans = PremiumPlan.allCases
    let features = PremiumFeature.features

    private let simulatedDelay: Duration = .seconds(1.5)

    func select(_ plan: PremiumPlan) {
        selectedPlan = plan
    }

    // MARK: - Subscription

    func startFreeTrial() async {
        guard !isLoading else { return }

        guard !isSubscribed else {
            alert = .alreadySubscribed
            return
        }

        await performSimulatedRequest()
        isSubscribed = true
        alert = .purchased(selectedPlan)
    }

    func restorePurchases() async {
        guard !isLoading else { return }

        await performSimulatedRequest()
        alert = isSubscribed ? .restored : .nothingToRestore
    }

    private func performSimulatedRequest() async {
        isLoading = true
        defer { isLoading = false }
        try? await Task.sleep(for: simulatedDelay)
    }
}
