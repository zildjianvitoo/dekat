import SwiftUI

struct DailyCheckInView: View {
    @EnvironmentObject private var appState: AppState
    @State private var selectedMood: Mood = .calm
    @State private var energyLevel: Double = 3
    @State private var selectedNeed: EmotionalNeed = .beingSeen
    @State private var selectedAvailability: AvailabilityStatus = .available
    @State private var note = ""
    @State private var didSubmit = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppSpacing.xl) {
                header
                moodSection
                energySection
                needSection
                availabilitySection
                noteSection
                submitSection
            }
            .padding()
        }
        .background(AppColors.background)
        .navigationTitle("Check-In")
        .sensoryFeedback(.success, trigger: didSubmit)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            Text("How are you showing up today?")
                .font(.title2.bold())

            Text("A short check-in gives \(appState.partnerName) context without needing a long chat.")
                .font(.body)
                .foregroundStyle(AppColors.secondaryText)
        }
    }

    private var moodSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            Text("Mood")
                .font(.headline)

            FlowLayout(spacing: AppSpacing.sm) {
                ForEach(Mood.allCases) { mood in
                    MoodChip(mood: mood, isSelected: selectedMood == mood) {
                        selectedMood = mood
                    }
                }
            }
        }
        .dekatCard()
    }

    private var energySection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            HStack {
                Text("Energy")
                    .font(.headline)
                Spacer()
                Text("\(Int(energyLevel))/5")
                    .font(.headline)
                    .foregroundStyle(AppColors.coral)
            }

            Slider(value: $energyLevel, in: 1...5, step: 1) {
                Text("Energy level")
            } minimumValueLabel: {
                Image(systemName: "battery.25")
            } maximumValueLabel: {
                Image(systemName: "battery.100")
            }
            .tint(AppColors.coral)
        }
        .dekatCard()
    }

    private var needSection: some View {
        selectionSection(
            title: "What would help?",
            options: EmotionalNeed.allCases,
            selected: selectedNeed,
            titleKeyPath: \.title
        ) { selectedNeed = $0 }
    }

    private var availabilitySection: some View {
        selectionSection(
            title: "Availability",
            options: AvailabilityStatus.allCases,
            selected: selectedAvailability,
            titleKeyPath: \.gentleCopy
        ) { selectedAvailability = $0 }
    }

    private var noteSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            Text("Optional note")
                .font(.headline)

            TextField("A tiny bit of context...", text: $note, axis: .vertical)
                .lineLimit(3, reservesSpace: true)
                .textFieldStyle(.roundedBorder)
        }
        .dekatCard()
    }

    private var submitSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            PrimaryButton(title: "Share today's check-in", systemImage: "heart.fill") {
                appState.submitCheckIn(
                    mood: selectedMood,
                    energyLevel: Int(energyLevel),
                    emotionalNeed: selectedNeed,
                    availabilityStatus: selectedAvailability,
                    note: note
                )
                didSubmit.toggle()
            }

            if didSubmit {
                Label("Pasanganmu akan lebih mengerti harimu sekarang.", systemImage: "checkmark.circle.fill")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(AppColors.connectedGreen)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
    }

    private func selectionSection<Option: Identifiable & Equatable>(
        title: String,
        options: [Option],
        selected: Option,
        titleKeyPath: KeyPath<Option, String>,
        onSelect: @escaping (Option) -> Void
    ) -> some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            Text(title)
                .font(.headline)

            VStack(spacing: AppSpacing.sm) {
                ForEach(options) { option in
                    Button {
                        onSelect(option)
                    } label: {
                        HStack(spacing: AppSpacing.md) {
                            Text(option[keyPath: titleKeyPath])
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(AppColors.primaryText)
                                .frame(maxWidth: .infinity, alignment: .leading)

                            if selected == option {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(AppColors.coral)
                            }
                        }
                        .padding(AppSpacing.md)
                        .background(
                            selected == option ? AppColors.coral.opacity(0.12) : AppColors.surfaceElevated,
                            in: RoundedRectangle(cornerRadius: 14, style: .continuous)
                        )
                    }
                    .buttonStyle(.plain)
                    .accessibilityAddTraits(selected == option ? .isSelected : [])
                }
            }
        }
        .dekatCard()
    }
}

private struct FlowLayout: Layout {
    var spacing: CGFloat

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? 0
        return layout(in: width, subviews: subviews).size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = layout(in: bounds.width, subviews: subviews)
        for (index, frame) in result.frames.enumerated() {
            subviews[index].place(
                at: CGPoint(x: bounds.minX + frame.minX, y: bounds.minY + frame.minY),
                proposal: ProposedViewSize(frame.size)
            )
        }
    }

    private func layout(in width: CGFloat, subviews: Subviews) -> (size: CGSize, frames: [CGRect]) {
        var frames: [CGRect] = []
        var cursor = CGPoint.zero
        var rowHeight: CGFloat = 0
        let availableWidth = max(width, 1)

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if cursor.x > 0, cursor.x + size.width > availableWidth {
                cursor.x = 0
                cursor.y += rowHeight + spacing
                rowHeight = 0
            }

            frames.append(CGRect(origin: cursor, size: size))
            cursor.x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }

        return (
            CGSize(width: availableWidth, height: cursor.y + rowHeight),
            frames
        )
    }
}

#Preview {
    NavigationStack {
        DailyCheckInView()
    }
    .environmentObject(AppState(hasCompletedOnboarding: true))
}
