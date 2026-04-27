import Foundation

enum DateHelper {
    static func daysUntil(_ date: Date, calendar: Calendar = .current) -> Int {
        let start = calendar.startOfDay(for: .now)
        let end = calendar.startOfDay(for: date)
        return max(calendar.dateComponents([.day], from: start, to: end).day ?? 0, 0)
    }

    static func formattedCountdownDate(_ date: Date) -> String {
        date.formatted(.dateTime.day().month(.wide).year())
    }
}
