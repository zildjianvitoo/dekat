import Foundation

struct DailyCheckIn: Identifiable, Codable, Equatable {
    let id: String
    let coupleId: String
    let userId: String
    var mood: Mood
    var energyLevel: Int
    var emotionalNeed: EmotionalNeed
    var availabilityStatus: AvailabilityStatus
    var note: String?
    var createdAt: Date

    init(
        id: String = UUID().uuidString,
        coupleId: String,
        userId: String,
        mood: Mood,
        energyLevel: Int,
        emotionalNeed: EmotionalNeed,
        availabilityStatus: AvailabilityStatus,
        note: String? = nil,
        createdAt: Date = .now
    ) {
        self.id = id
        self.coupleId = coupleId
        self.userId = userId
        self.mood = mood
        self.energyLevel = min(max(energyLevel, 1), 5)
        self.emotionalNeed = emotionalNeed
        self.availabilityStatus = availabilityStatus
        self.note = note
        self.createdAt = createdAt
    }
}
