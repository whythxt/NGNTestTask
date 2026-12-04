import SwiftUI

struct PlanOptionRow: View {
    let plan: PremiumPlan
    let isSelected: Bool
    let onSelect: () -> Void

    var body: some View {
        Button(action: onSelect) {
            HStack(spacing: 8) {
                Image(isSelected ? .iconSelectorChecked : .iconSelectorEmpty)
                    .frame(width: 24, height: 24)

                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 8) {
                        Text(plan.title)
                            .font(.headline)
                            .foregroundStyle(.appPrimary)

                        if let badge = plan.badge {
                            Text(badge)
                                .font(.system(size: 10, weight: .semibold))
                                .textCase(.uppercase)
                                .foregroundStyle(.white)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 2)
                                .background(.appBadge, in: .rect(cornerRadius: 6))
                        }
                    }

                    Text(plan.description)
                        .font(.footnote)
                        .foregroundStyle(.appSecondary)
                }

                Spacer(minLength: 8)

                Text(plan.price)
                    .font(.headline)
                    .foregroundStyle(.appPrimary)
            }
            .padding(12)
            .background(.white, in: .rect(cornerRadius: 12))
            .overlay {
                RoundedRectangle(cornerRadius: 12)
                    .strokeBorder(.appAccent, lineWidth: 2)
                    .opacity(isSelected ? 1 : 0)
            }
            .contentShape(.rect(cornerRadius: 12))
            .animation(.snappy(duration: 0.2), value: isSelected)
        }
        .buttonStyle(.tapScale)
    }
}

#Preview {
    VStack(spacing: 8) {
        PlanOptionRow(plan: .yearly, isSelected: false, onSelect: { })
        PlanOptionRow(plan: .monthly, isSelected: true, onSelect: { })
    }
    .padding()
}
