import SwiftUI

struct OnboardingRelationshipView: View {
    let onCreate: () -> Void
    let onJoin: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Create your shared space")
                .font(.title.bold())

            Text("For now, pairing is simulated so we can focus on the daily presence loop.")
                .foregroundStyle(.secondary)

            Button(action: onCreate) {
                Label("Create our space", systemImage: "plus.circle.fill")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)

            Button(action: onJoin) {
                Label("Join with code", systemImage: "number.circle.fill")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
            .controlSize(.large)

            Spacer()
        }
        .padding()
        .navigationTitle("Relationship")
    }
}

#Preview {
    NavigationStack {
        OnboardingRelationshipView(onCreate: {}, onJoin: {})
    }
}
