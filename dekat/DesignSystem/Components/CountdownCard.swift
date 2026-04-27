import SwiftUI

struct CountdownCard: View {
    let meetAgainDate: Date?
    var mission: String = "Plan one thing you want to do together."

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            HStack {
                Label("Sampai ketemu", systemImage: "calendar.badge.clock")
                    .font(.headline)
                Spacer()
            }

            if let meetAgainDate {
                Text("\(DateHelper.daysUntil(meetAgainDate)) days")
                    .font(.system(.largeTitle, design: .rounded, weight: .bold))

                Text("Until \(DateHelper.formattedCountdownDate(meetAgainDate))")
                    .font(.subheadline)
                    .foregroundStyle(AppColors.secondaryText)

                Divider()

                Text("This week's mission")
                    .font(.caption.weight(.semibold))
                    .textCase(.uppercase)
                    .foregroundStyle(AppColors.secondaryText)

                Text(mission)
                    .font(.subheadline.weight(.semibold))
            } else {
                Text("Belum ada tanggal bertemu.")
                    .font(.headline)

                Text("Kita bisa isi nanti ketika tanggalnya sudah jelas.")
                    .font(.subheadline)
                    .foregroundStyle(AppColors.secondaryText)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .dekatCard()
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    VStack(spacing: AppSpacing.lg) {
        CountdownCard(meetAgainDate: Calendar.current.date(byAdding: .day, value: 24, to: .now))
        CountdownCard(meetAgainDate: nil)
    }
    .padding()
    .background(AppColors.background)
}
