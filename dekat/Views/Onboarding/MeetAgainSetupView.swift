import SwiftUI

struct MeetAgainSetupView: View {
    @Binding var meetAgainDate: Date
    let onFinish: (Date?) -> Void

    var body: some View {
        Form {
            Section {
                DatePicker(
                    "Meet again date",
                    selection: $meetAgainDate,
                    in: Date()...,
                    displayedComponents: .date
                )
            } footer: {
                Text("This becomes your shared countdown. You can edit it later.")
            }

            Button("Finish setup") {
                onFinish(meetAgainDate)
            }

            Button("Skip for now") {
                onFinish(nil)
            }
            .foregroundStyle(.secondary)
        }
        .navigationTitle("Countdown")
    }
}

#Preview {
    NavigationStack {
        MeetAgainSetupView(
            meetAgainDate: .constant(Calendar.current.date(byAdding: .day, value: 24, to: .now) ?? .now),
            onFinish: { _ in }
        )
    }
}
