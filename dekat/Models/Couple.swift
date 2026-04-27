import Foundation

struct Couple: Identifiable, Codable, Equatable {
    let id: String
    var partnerAUserId: String
    var partnerBUserId: String?
    var inviteCode: String
    var meetAgainDate: Date?
    var createdAt: Date

    init(
        id: String = UUID().uuidString,
        partnerAUserId: String,
        partnerBUserId: String? = nil,
        inviteCode: String,
        meetAgainDate: Date? = nil,
        createdAt: Date = .now
    ) {
        self.id = id
        self.partnerAUserId = partnerAUserId
        self.partnerBUserId = partnerBUserId
        self.inviteCode = inviteCode
        self.meetAgainDate = meetAgainDate
        self.createdAt = createdAt
    }
}
