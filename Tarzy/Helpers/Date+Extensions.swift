//
//  Date+Extensions.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 18.02.2026.
//

import Foundation

extension Date {
    func monthYearString() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        return formatter.string(from: self)
    }

    func dayString() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d"
        return formatter.string(from: self)
    }
    
    var dateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, MMMM d"
        formatter.locale = Locale(identifier: "en_US")
        return formatter.string(from: Date())
    }

    func isSameDay(as date: Date) -> Bool {
        Calendar.current.isDate(self, inSameDayAs: date)
    }

    var isToday: Bool {
        Calendar.current.isDateInToday(self)
    }
    
    var isInFuture: Bool {
        self > Date() && !self.isToday
    }
    
    var weekdayLabel: String {
         let formatter = DateFormatter()
         formatter.dateFormat = "EEE"
         formatter.locale = Locale(identifier: "en_US")
         return formatter.string(from: self).uppercased()
     }
    
    var startOfWeek: Date {
        let calendar = Calendar.current
        let weekday = calendar.component(.weekday, from: self)
        let daysFromMonday = (weekday + 5) % 7
        return calendar.date(byAdding: .day, value: -daysFromMonday, to: self) ?? self
    }

    var weekDates: [Date] {
        (0..<7).compactMap {
            Calendar.current.date(byAdding: .day, value: $0, to: startOfWeek)
        }
    }
}
