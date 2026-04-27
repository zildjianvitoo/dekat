import Foundation

enum MockData {
    static let user = AppUser(
        id: "user-naya",
        name: "Naya",
        partnerName: "Dio",
        createdAt: .now.addingTimeInterval(-86_400 * 8)
    )

    static let partnerId = "user-dio"

    static let couple = Couple(
        id: "couple-naya-dio",
        partnerAUserId: user.id,
        partnerBUserId: partnerId,
        inviteCode: "DEKAT7",
        meetAgainDate: Calendar.current.date(byAdding: .day, value: 24, to: .now),
        createdAt: .now.addingTimeInterval(-86_400 * 8)
    )

    static let partnerCheckIn = DailyCheckIn(
        coupleId: couple.id,
        userId: partnerId,
        mood: .tired,
        energyLevel: 2,
        emotionalNeed: .lightConversation,
        availabilityStatus: .lowEnergy,
        note: "Long work day, but still want a short goodnight text.",
        createdAt: .now.addingTimeInterval(-3_600)
    )

    static let userCheckIn = DailyCheckIn(
        coupleId: couple.id,
        userId: user.id,
        mood: .missingYou,
        energyLevel: 3,
        emotionalNeed: .reassurance,
        availabilityStatus: .canCallTonight,
        note: "Missing you a little extra today.",
        createdAt: .now.addingTimeInterval(-7_200)
    )

    static let recentPings = [
        PresencePing(
            coupleId: couple.id,
            senderId: partnerId,
            receiverId: user.id,
            type: .notIgnoringYou,
            createdAt: .now.addingTimeInterval(-10_800),
            isRead: true
        ),
        PresencePing(
            coupleId: couple.id,
            senderId: user.id,
            receiverId: partnerId,
            type: .virtualHug,
            createdAt: .now.addingTimeInterval(-18_000),
            isRead: true
        )
    ]
}
