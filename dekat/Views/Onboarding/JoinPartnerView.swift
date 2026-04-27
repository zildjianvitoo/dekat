import SwiftUI

struct JoinPartnerView: View {
    @State private var inviteCode = ""
    let onContinue: () -> Void

    private var canContinue: Bool {
        !inviteCode.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        Form {
            Section {
                TextField("Invite code", text: $inviteCode)
                    .textInputAutocapitalization(.characters)
                    .autocorrectionDisabled()
            } footer: {
                Text("Any non-empty code works in this local prototype.")
            }

            Button("Continue", action: onContinue)
                .disabled(!canContinue)
        }
        .navigationTitle("Join")
    }
}

#Preview {
    NavigationStack {
        JoinPartnerView(onContinue: {})
    }
}
