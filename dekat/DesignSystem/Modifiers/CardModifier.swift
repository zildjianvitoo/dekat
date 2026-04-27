import SwiftUI

struct CardModifier: ViewModifier {
    var cornerRadius: CGFloat = 20

    func body(content: Content) -> some View {
        content
            .padding(AppSpacing.lg)
            .background(AppColors.surface, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(.white.opacity(0.12), lineWidth: 1)
            }
            .shadow(color: .black.opacity(0.06), radius: 14, x: 0, y: 8)
    }
}

extension View {
    func dekatCard(cornerRadius: CGFloat = 20) -> some View {
        modifier(CardModifier(cornerRadius: cornerRadius))
    }
}

#Preview {
    Text("Soft card surface")
        .font(.headline)
        .frame(maxWidth: .infinity, alignment: .leading)
        .dekatCard()
        .padding()
        .background(AppColors.background)
}
