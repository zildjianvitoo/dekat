import SwiftUI

struct PresencePingButton: View {
    let ping: PresencePingType
    var tint: Color = AppColors.coral
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: AppSpacing.sm) {
                Image(systemName: ping.symbolName)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(tint)

                Text(ping.title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(AppColors.primaryText)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .frame(maxWidth: .infinity, minHeight: 74, alignment: .leading)
            .padding(AppSpacing.md)
            .background(tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Send \(ping.title)")
    }
}

#Preview {
    LazyVGrid(columns: [GridItem(.adaptive(minimum: 140))], spacing: AppSpacing.md) {
        PresencePingButton(ping: .thinkingOfYou, tint: AppColors.coral, action: {})
        PresencePingButton(ping: .virtualHug, tint: AppColors.lavender, action: {})
        PresencePingButton(ping: .proudOfYou, tint: AppColors.warmGold, action: {})
        PresencePingButton(ping: .callTonight, tint: AppColors.calmBlue, action: {})
    }
    .padding()
    .background(AppColors.background)
}
