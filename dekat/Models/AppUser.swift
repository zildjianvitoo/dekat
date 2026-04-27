import Foundation

struct AppUser: Identifiable, Codable, Equatable {
    let id: String
    var name: String
    var partnerName: String?
    var timezoneIdentifier: String
    var createdAt: Date

    init(
        id: String = UUID().uuidString,
        name: String,
        partnerName: String? = nil,
        timezoneIdentifier: String = TimeZone.current.identifier,
        createdAt: Date = .now
    ) {
        self.id = id
        self.name = name
        self.partnerName = partnerName
        self.timezoneIdentifier = timezoneIdentifier
        self.createdAt = createdAt
    }
}
