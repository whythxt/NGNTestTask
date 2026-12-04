import SwiftUI

struct FeatureRow: View {
    let feature: PremiumFeature

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(feature.icon)
                .frame(width: 32, height: 32)

            VStack(alignment: .leading, spacing: 0) {
                Text(feature.title)
                    .fontWeight(.semibold)
                    .foregroundStyle(.appTitle)

                Text(feature.subtitle)
                    .foregroundStyle(.appSecondary)
            }
            .font(.subheadline)
        }
    }
}

#Preview {
    FeatureRow(feature: PremiumFeature.features[0])
        .padding()
}
