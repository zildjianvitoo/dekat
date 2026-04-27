import Foundation
import Combine

@MainActor
final class AppState: ObservableObject {
    @Published var hasCompletedOnboarding: Bool
    @Published var currentUser: AppUser
    @Published var couple: Couple
    @Published var checkIns: [DailyCheckIn]
    @Published var recentPings: [PresencePing]
    @Published var lastSentPing: PresencePing?

    init(hasCompletedOnboarding: Bool = false) {
        self.hasCompletedOnboarding = hasCompletedOnboarding
        self.currentUser = MockData.user
        self.couple = MockData.couple
        self.checkIns = [MockData.partnerCheckIn, MockData.userCheckIn]
            .sorted { $0.createdAt > $1.createdAt }
        self.recentPings = MockData.recentPings
            .sorted { $0.createdAt > $1.createdAt }
    }

    var partnerName: String {
        currentUser.partnerName?.isEmpty == false ? currentUser.partnerName! : "your partner"
    }

    var latestPartnerCheckIn: DailyCheckIn? {
        checkIns.first { $0.userId != currentUser.id }
    }

    var latestUserCheckIn: DailyCheckIn? {
        checkIns.first { $0.userId == currentUser.id }
    }

    var meetAgainDate: Date? {
        couple.meetAgainDate
    }

    func completeOnboarding(userName: String, partnerName: String, meetAgainDate: Date?, inviteCode: String? = nil) {
        let trimmedUserName = userName.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedPartnerName = partnerName.trimmingCharacters(in: .whitespacesAndNewlines)
        let user = AppUser(
            name: trimmedUserName.isEmpty ? "You" : trimmedUserName,
            partnerName: trimmedPartnerName.isEmpty ? "your partner" : trimmedPartnerName
        )

        currentUser = user
        couple = Couple(
            partnerAUserId: user.id,
            partnerBUserId: MockData.partnerId,
            inviteCode: inviteCode ?? InviteCodeGenerator.generate(),
            meetAgainDate: meetAgainDate
        )
        checkIns = []
        recentPings = []
        lastSentPing = nil
        hasCompletedOnboarding = true
    }

    func submitCheckIn(
        mood: Mood,
        energyLevel: Int,
        emotionalNeed: EmotionalNeed,
        availabilityStatus: AvailabilityStatus,
        note: String?
    ) {
        let checkIn = DailyCheckIn(
            coupleId: couple.id,
            userId: currentUser.id,
            mood: mood,
            energyLevel: energyLevel,
            emotionalNeed: emotionalNeed,
            availabilityStatus: availabilityStatus,
            note: note?.trimmingCharacters(in: .whitespacesAndNewlines).nilIfEmpty
        )
        checkIns.removeAll { $0.userId == currentUser.id && Calendar.current.isDateInToday($0.createdAt) }
        checkIns.insert(checkIn, at: 0)
    }

    @discardableResult
    func sendPing(_ type: PresencePingType) -> PresencePing {
        let ping = PresencePing(
            coupleId: couple.id,
            senderId: currentUser.id,
            receiverId: couple.partnerBUserId,
            type: type
        )
        recentPings.insert(ping, at: 0)
        lastSentPing = ping
        return ping
    }

    func updateMeetAgainDate(_ date: Date?) {
        couple.meetAgainDate = date
    }
}

private extension String {
    var nilIfEmpty: String? {
        isEmpty ? nil : self
    }
}
