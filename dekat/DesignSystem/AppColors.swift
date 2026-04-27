import SwiftUI

enum AppColors {
    static let background = Color(.systemGroupedBackground)
    static let surface = Color(.secondarySystemGroupedBackground)
    static let surfaceElevated = Color(.tertiarySystemGroupedBackground)
    static let primaryText = Color.primary
    static let secondaryText = Color.secondary

    static let coral = Color(red: 0.94, green: 0.39, blue: 0.34)
    static let lavender = Color(red: 0.58, green: 0.48, blue: 0.82)
    static let calmBlue = Color(red: 0.25, green: 0.53, blue: 0.78)
    static let connectedGreen = Color(red: 0.20, green: 0.57, blue: 0.43)
    static let warmGold = Color(red: 0.86, green: 0.60, blue: 0.24)

    static let warmGradient = LinearGradient(
        colors: [
            Color(red: 0.98, green: 0.72, blue: 0.62),
            Color(red: 0.66, green: 0.56, blue: 0.88)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}
