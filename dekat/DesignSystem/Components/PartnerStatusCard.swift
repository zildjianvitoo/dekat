import SwiftUI

struct PartnerStatusCard: View {
    let partnerName: String
    let checkIn: DailyCheckIn?

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            HStack(alignment: .top, spacing: AppSpacing.md) {
                Image(systemName: checkIn?.mood.symbolName ?? "heart.circle.fill")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(AppColors.lavender)
                    .frame(width: 38, height: 38)
                    .background(AppColors.lavender.opacity(0.14), in: Circle())

                VStack(alignment: .leading, spacing: AppSpacing.xs) {
                    Text(partnerTitle)
                        .font(.headline)

                    Text(statusCopy)
                        .font(.subheadline)
                        .foregroundStyle(AppColors.secondaryText)
                }
            }

            if let checkIn {
                Divider()

                VStack(alignment: .leading, spacing: AppSpacing.xs) {
                    Text(checkIn.availabilityStatus.gentleCopy)
                        .font(.subheadline.weight(.semibold))

                    Text(checkIn.emotionalNeed.partnerGuidance)
                        .font(.subheadline)
                        .foregroundStyle(AppColors.secondaryText)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .dekatCard()
        .accessibilityElement(children: .combine)
    }

    private var partnerTitle: String {
        guard let checkIn else {
            return "\(partnerName)'s status"
        }
        return "\(partnerName) is \(checkIn.mood.title.lowercased()) today"
    }

    private var statusCopy: String {
        guard let checkIn else {
            return "No check-in yet today."
        }
        return "Energy \(checkIn.energyLevel) of 5"
    }
}

#Preview {
    VStack(spacing: AppSpacing.lg) {
        PartnerStatusCard(partnerName: "Dio", checkIn: MockData.partnerCheckIn)
        PartnerStatusCard(partnerName: "Dio", checkIn: nil)
    }
    .padding()
    .background(AppColors.background)
}
