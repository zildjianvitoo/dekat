import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppSpacing.lg) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Hi, \(appState.currentUser.name)")
                        .font(.largeTitle.bold())

                    Text("Here is how you and \(appState.partnerName) are showing up today.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                }

                PartnerStatusCard(
                    partnerName: appState.partnerName,
                    checkIn: appState.latestPartnerCheckIn
                )

                todaySummaryCard

                VStack(alignment: .leading, spacing: AppSpacing.md) {
                    Text("Quick presence")
                        .font(.headline)

                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 140), spacing: AppSpacing.md)], spacing: AppSpacing.md) {
                        ForEach(Array(quickPings.enumerated()), id: \.element.id) { index, ping in
                            PresencePingButton(ping: ping, tint: pingTint(for: index)) {
                                appState.sendPing(ping)
                            }
                        }
                    }

                    if let lastSentPing = appState.lastSentPing {
                        Text("Sent \(lastSentPing.message) to \(appState.partnerName).")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }

                CountdownCard(meetAgainDate: appState.meetAgainDate)
            }
            .padding()
        }
        .background(AppColors.background)
        .navigationTitle("Dekat")
    }

    private var quickPings: [PresencePingType] {
        [.thinkingOfYou, .virtualHug, .proudOfYou, .callTonight]
    }

    @ViewBuilder
    private var todaySummaryCard: some View {
        if let checkIn = appState.latestUserCheckIn {
            VStack(alignment: .leading, spacing: AppSpacing.sm) {
                Label("Your check-in today", systemImage: "heart.text.square.fill")
                    .font(.headline)

                Text("\(checkIn.mood.title), energy \(checkIn.energyLevel)/5")
                    .font(.subheadline.weight(.semibold))

                Text(checkIn.availabilityStatus.gentleCopy)
                    .font(.subheadline)
                    .foregroundStyle(AppColors.secondaryText)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .dekatCard()
        } else {
            VStack(alignment: .leading, spacing: AppSpacing.sm) {
                Label("No check-in yet", systemImage: "heart.text.square")
                    .font(.headline)

                Text("Share a tiny bit of context so \(appState.partnerName) understands your day.")
                    .font(.subheadline)
                    .foregroundStyle(AppColors.secondaryText)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .dekatCard()
        }
    }

    private func pingTint(for index: Int) -> Color {
        switch index % 4 {
        case 0: AppColors.coral
        case 1: AppColors.lavender
        case 2: AppColors.warmGold
        default: AppColors.calmBlue
        }
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
    .environmentObject(AppState(hasCompletedOnboarding: true))
}
