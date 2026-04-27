import SwiftUI

struct OnboardingNameView: View {
    @Binding var userName: String
    @Binding var partnerName: String
    let onContinue: () -> Void

    private var canContinue: Bool {
        !userName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
            !partnerName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        Form {
            Section {
                TextField("Your name", text: $userName)
                    .textContentType(.givenName)
                TextField("Partner name", text: $partnerName)
                    .textContentType(.givenName)
            } header: {
                Text("Let's make this feel personal")
            } footer: {
                Text("Names stay in this prototype for now.")
            }

            Button("Continue", action: onContinue)
                .disabled(!canContinue)
        }
        .navigationTitle("Names")
    }
}

#Preview {
    NavigationStack {
        OnboardingNameView(
            userName: .constant("Naya"),
            partnerName: .constant("Dio"),
            onContinue: {}
        )
    }
}
