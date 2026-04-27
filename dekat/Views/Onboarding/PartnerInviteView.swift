import SwiftUI

struct PartnerInviteView: View {
    let inviteCode: String
    let onContinue: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Text("Your invite code")
                .font(.title.bold())

            Text(inviteCode)
                .font(.system(size: 42, weight: .bold, design: .rounded))
                .monospaced()
                .padding()
                .frame(maxWidth: .infinity)
                .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 20, style: .continuous))

            Text("Share this with your partner later. Real sync will come after the MVP loop feels right.")
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Spacer()

            PrimaryButton(title: "Continue", systemImage: "arrow.right", action: onContinue)
        }
        .padding()
        .navigationTitle("Invite")
        .background(AppColors.background)
    }
}

#Preview {
    NavigationStack {
        PartnerInviteView(inviteCode: "DEKAT7", onContinue: {})
    }
}
