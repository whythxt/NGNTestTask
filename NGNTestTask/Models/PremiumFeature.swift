import DeveloperToolsSupport

struct PremiumFeature: Identifiable {
    let icon: ImageResource
    let title: String
    let subtitle: String

    var id: String { title }
}

extension PremiumFeature {
    static let features: [PremiumFeature] = [
        PremiumFeature(icon: .iconPieces, title: "500+ curated pieces", subtitle: "Hand-picked for each build set"),
        PremiumFeature(icon: .iconShipping, title: "Free shipping, monthly", subtitle: "New crate at your door every month"),
        PremiumFeature(icon: .iconGuides, title: "Exclusive build guides", subtitle: "Step-by-step in the companion app"),
        PremiumFeature(icon: .iconCancel, title: "Cancel anytime", subtitle: "No questions, no fees")
    ]
}
