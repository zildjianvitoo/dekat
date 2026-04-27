import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var appState: AppState
    @State private var isConfirmingReset = false

    var body: some View {
        List {
            Section("Relationship") {
                LabeledContent("You", value: appState.currentUser.name)
                LabeledContent("Partner", value: appState.partnerName)
                LabeledContent("Invite code", value: appState.couple.inviteCode)
            }

            Section("Privacy") {
                Text("Dekat should never use location tracking, public profiles, online surveillance, or relationship scores.")
                    .font(.subheadline)
                    .foregroundStyle(AppColors.secondaryText)
            }

            Section {
                Button("Reset prototype data", role: .destructive) {
                    isConfirmingReset = true
                }
            }
        }
        .navigationTitle("Settings")
        .confirmationDialog("Reset prototype data?", isPresented: $isConfirmingReset, titleVisibility: .visible) {
            Button("Reset", role: .destructive) {
                resetPrototype()
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("This clears local onboarding and returns the app to the first screen.")
        }
    }

    private func resetPrototype() {
        let freshState = AppState()
        appState.hasCompletedOnboarding = false
        appState.currentUser = freshState.currentUser
        appState.couple = freshState.couple
        appState.checkIns = freshState.checkIns
        appState.recentPings = freshState.recentPings
        appState.lastSentPing = nil
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
    .environmentObject(AppState(hasCompletedOnboarding: true))
}
