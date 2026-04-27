import SwiftUI

struct UsView: View {
    @EnvironmentObject private var appState: AppState
    @State private var isEditingMeetDate = false
    @State private var draftMeetDate = Date()

    var body: some View {
        List {
            Section("Meet again") {
                if let meetAgainDate = appState.meetAgainDate {
                    LabeledContent("Countdown", value: "\(DateHelper.daysUntil(meetAgainDate)) days")
                    LabeledContent("Date", value: DateHelper.formattedCountdownDate(meetAgainDate))
                } else {
                    Text("Belum ada tanggal bertemu. Kita bisa isi nanti.")
                        .foregroundStyle(.secondary)
                }

                Button("Edit meet date") {
                    draftMeetDate = appState.meetAgainDate ?? .now
                    isEditingMeetDate = true
                }
            }

            Section("Relationship space") {
                LabeledContent("Invite code", value: appState.couple.inviteCode)
                LabeledContent("Partner", value: appState.partnerName)
            }

            Section("Mini mission") {
                Text("Choose one thing you want to do together when you meet.")
            }
        }
        .navigationTitle("Us")
        .toolbar {
            NavigationLink {
                SettingsView()
            } label: {
                Image(systemName: "gearshape.fill")
            }
            .accessibilityLabel("Settings")
        }
        .sheet(isPresented: $isEditingMeetDate) {
            NavigationStack {
                Form {
                    DatePicker(
                        "Meet again date",
                        selection: $draftMeetDate,
                        in: Date()...,
                        displayedComponents: .date
                    )
                }
                .navigationTitle("Meet Date")
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") {
                            isEditingMeetDate = false
                        }
                    }

                    ToolbarItem(placement: .confirmationAction) {
                        Button("Save") {
                            appState.updateMeetAgainDate(draftMeetDate)
                            isEditingMeetDate = false
                        }
                    }
                }
            }
            .presentationDetents([.medium])
        }
    }
}

#Preview {
    NavigationStack {
        UsView()
    }
    .environmentObject(AppState(hasCompletedOnboarding: true))
}
