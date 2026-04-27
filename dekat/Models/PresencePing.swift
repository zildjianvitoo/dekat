import Foundation

struct PresencePing: Identifiable, Codable, Equatable {
    let id: String
    let coupleId: String
    let senderId: String
    let receiverId: String?
    var type: PresencePingType
    var message: String
    var createdAt: Date
    var isRead: Bool

    init(
        id: String = UUID().uuidString,
        coupleId: String,
        senderId: String,
        receiverId: String? = nil,
        type: PresencePingType,
        message: String? = nil,
        createdAt: Date = .now,
        isRead: Bool = false
    ) {
        self.id = id
        self.coupleId = coupleId
        self.senderId = senderId
        self.receiverId = receiverId
        self.type = type
        self.message = message ?? type.title
        self.createdAt = createdAt
        self.isRead = isRead
    }
}
