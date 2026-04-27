import Foundation

enum Mood: String, Codable, CaseIterable, Identifiable {
    case happy
    case calm
    case tired
    case anxious
    case missingYou
    case overwhelmed
    case neutral

    var id: String { rawValue }

    var title: String {
        switch self {
        case .happy: "Happy"
        case .calm: "Calm"
        case .tired: "Tired"
        case .anxious: "Anxious"
        case .missingYou: "Missing you"
        case .overwhelmed: "Overwhelmed"
        case .neutral: "Neutral"
        }
    }

    var symbolName: String {
        switch self {
        case .happy: "sun.max.fill"
        case .calm: "leaf.fill"
        case .tired: "moon.zzz.fill"
        case .anxious: "cloud.rain.fill"
        case .missingYou: "heart.fill"
        case .overwhelmed: "tornado"
        case .neutral: "circle.fill"
        }
    }
}

enum EmotionalNeed: String, Codable, CaseIterable, Identifiable {
    case reassurance
    case space
    case shortCall
    case encouragement
    case lightConversation
    case beingSeen
    case helpPlanningCall

    var id: String { rawValue }

    var title: String {
        switch self {
        case .reassurance: "I need reassurance"
        case .space: "I need space"
        case .shortCall: "I need a short call"
        case .encouragement: "I need encouragement"
        case .lightConversation: "I need light conversation"
        case .beingSeen: "I just want to be seen"
        case .helpPlanningCall: "Help me plan our next call"
        }
    }

    var partnerGuidance: String {
        switch self {
        case .reassurance: "A small reassuring message would help today."
        case .space: "Give them a little room, while staying kind."
        case .shortCall: "A short call could mean a lot."
        case .encouragement: "A few encouraging words could lift their day."
        case .lightConversation: "Keep things light and easy."
        case .beingSeen: "Let them know you noticed how they feel."
        case .helpPlanningCall: "Help choose a simple time to reconnect."
        }
    }
}

enum AvailabilityStatus: String, Codable, CaseIterable, Identifiable {
    case available
    case busy
    case inClass
    case atWork
    case resting
    case lowEnergy
    case sleepingSoon
    case needSpace
    case canCallTonight

    var id: String { rawValue }

    var title: String {
        switch self {
        case .available: "Available now"
        case .busy: "Busy until later"
        case .inClass: "In class"
        case .atWork: "At work"
        case .resting: "Resting"
        case .lowEnergy: "Low energy"
        case .sleepingSoon: "Sleeping soon"
        case .needSpace: "Need space"
        case .canCallTonight: "Can call tonight"
        }
    }

    var gentleCopy: String {
        switch self {
        case .available: "Available for a little while."
        case .busy: "Busy now, not ignoring you."
        case .inClass: "In class, will come back later."
        case .atWork: "At work, still thinking of you."
        case .resting: "Resting for a bit."
        case .lowEnergy: "Low energy, not ignoring you."
        case .sleepingSoon: "Sleeping soon, still cares."
        case .needSpace: "Needs space, still cares."
        case .canCallTonight: "Open to a call tonight."
        }
    }
}

enum PresencePingType: String, Codable, CaseIterable, Identifiable {
    case thinkingOfYou
    case missYou
    case virtualHug
    case proudOfYou
    case goodLuck
    case imHere
    case callTonight
    case notIgnoringYou
    case needSpaceStillCare
    case textMeWhenFree

    var id: String { rawValue }

    var title: String {
        switch self {
        case .thinkingOfYou: "Thinking of you"
        case .missYou: "I miss you"
        case .virtualHug: "Virtual hug"
        case .proudOfYou: "Proud of you"
        case .goodLuck: "Good luck today"
        case .imHere: "I'm here"
        case .callTonight: "Can we call tonight?"
        case .notIgnoringYou: "Not ignoring you"
        case .needSpaceStillCare: "Need space, still care"
        case .textMeWhenFree: "Text me when free"
        }
    }

    var symbolName: String {
        switch self {
        case .thinkingOfYou: "sparkles"
        case .missYou: "heart.fill"
        case .virtualHug: "hands.sparkles.fill"
        case .proudOfYou: "star.fill"
        case .goodLuck: "paperplane.fill"
        case .imHere: "figure.wave"
        case .callTonight: "phone.fill"
        case .notIgnoringYou: "moon.fill"
        case .needSpaceStillCare: "leaf.fill"
        case .textMeWhenFree: "message.fill"
        }
    }
}
