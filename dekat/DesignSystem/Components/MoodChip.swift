import SwiftUI

struct MoodChip: View {
    let mood: Mood
    var isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Label(mood.title, systemImage: mood.symbolName)
                .font(.subheadline.weight(.semibold))
                .lineLimit(1)
                .padding(.horizontal, AppSpacing.md)
                .padding(.vertical, AppSpacing.sm)
                .foregroundStyle(isSelected ? .white : AppColors.primaryText)
                .background(
                    isSelected ? AppColors.coral : AppColors.surfaceElevated,
                    in: Capsule()
                )
        }
        .buttonStyle(.plain)
        .accessibilityLabel(mood.title)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview {
    VStack(alignment: .leading, spacing: AppSpacing.md) {
        MoodChip(mood: .calm, isSelected: true, action: {})
        MoodChip(mood: .missingYou, isSelected: false, action: {})
    }
    .padding()
    .background(AppColors.background)
}
