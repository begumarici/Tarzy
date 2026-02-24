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

    func isSameDay(as date: Date) -> Bool {
        Calendar.current.isDate(self, inSameDayAs: date)
    }

    var isToday: Bool {
        Calendar.current.isDateInToday(self)
    }
}
