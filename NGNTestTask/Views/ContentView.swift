import SwiftUI

struct ContentView: View {
    @State private var contentVm = ContentViewModel()
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                headerImage
                header
                featuresList

                VStack(spacing: 16) {
                    planOptions
                    footer
                }
            }
        }
        .ignoresSafeArea(edges: .top)
        .defaultScrollAnchor(.bottom, for: .alignment)
        .scrollIndicators(.hidden)
        .background(.appBackground)
        .overlay(alignment: .topTrailing) {
            Button {
                dismiss()
            } label: {
                Image(.iconClose)
                    .frame(width: 32, height: 32)
            }
            .padding(.trailing, 16)
            .buttonStyle(.tapScale)
        }
        .preferredColorScheme(.light)
    }

    // MARK: - Sections

    private var headerImage: some View {
        Image(.imgHeader)
            .resizable()
            .scaledToFill()
            .frame(height: 209, alignment: .top)
    }

    private var header: some View {
        VStack(spacing: 20) {
            VStack(spacing: 4) {
                Text("Premium Bricks")
                    .font(.title2.bold())
                    .foregroundStyle(.appTitle)

                Text("A curated crate of LEGO pieces, delivered to your door every month.")
                    .font(.subheadline)
                    .foregroundStyle(.appSecondary)
            }
            .multilineTextAlignment(.center)
            .padding(.horizontal, 50)
        }
    }

    private var featuresList: some View {
        VStack(alignment: .leading, spacing: 12) {
            ForEach(contentVm.features) { feature in
                FeatureRow(feature: feature)
            }
        }
    }

    private var planOptions: some View {
        VStack(spacing: 12) {
            VStack(spacing: 8) {
                ForEach(contentVm.plans) { plan in
                    PlanOptionRow(
                        plan: plan,
                        isSelected: contentVm.selectedPlan == plan,
                        onSelect: { contentVm.select(plan) }
                    )
                }
            }

            VStack(spacing: 6) {
                Button {
                    contentVm.startFreeTrial()
                } label: {
                    Text("Start Free Trial")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(.appAccent, in: .rect(cornerRadius: 12))
                }
                .buttonStyle(.tapScale)

                Text("Auto-renews at the price above until canceled in Settings\nCancel at least 24h before renewal.")
                    .font(.caption)
                    .foregroundStyle(.appSecondary)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(.horizontal, 16)
    }

    private var footer: some View {
        HStack(spacing: 8) {
            linkButton(
                title: "Restore Purchases",
                action: contentVm.restorePurchases
            )

            linkButton(
                title: "Terms of Use",
                action: contentVm.openTermsOfUse
            )

            linkButton(
                title: "Privacy Policy",
                action: contentVm.openPrivacyPolicy
            )
        }
        .padding(.horizontal, 16)
    }

    @ViewBuilder
    private func linkButton(
        title: String,
        action: @escaping () -> Void
    ) -> some View {
        Button(title, action: action)
            .font(.footnote)
            .foregroundStyle(.appAccent)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .buttonStyle(.tapScale)
    }
}

#Preview {
    ContentView()
}
