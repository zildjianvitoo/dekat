import SwiftUI

struct WelcomeView: View {
    let onStart: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Spacer()

            VStack(alignment: .leading, spacing: 12) {
                Text("Dekat")
                    .font(.largeTitle.bold())

                Text("Jauh tempatnya, dekat rasanya.")
                    .font(.title3.weight(.semibold))

                Text("Beri konteks kecil supaya pasanganmu tahu kamu sedang bagaimana.")
                    .font(.body)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            PrimaryButton(title: "Start", systemImage: "heart.fill", action: onStart)
        }
        .padding(24)
        .background(AppColors.background)
    }
}

#Preview {
    WelcomeView(onStart: {})
}
