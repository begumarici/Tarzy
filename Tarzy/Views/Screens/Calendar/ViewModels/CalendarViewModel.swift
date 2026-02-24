//
//  CalendarViewModel.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 18.02.2026.
//

import SwiftUI
import SwiftData

@Observable
class CalendarViewModel {

    // MARK: - State
    var currentMonth: Date = Date()
    var selectedDate: Date = Date()
    var showingLogSheet = false
    var entryToDelete: WearEntry?
    var showDeleteAlert = false

    private let calendar = Calendar.current

    // MARK: - Calendar Logic
    func changeMonth(by value: Int) {
        if let newMonth = calendar.date(byAdding: .month, value: value, to: currentMonth) {
            currentMonth = newMonth
        }
    }

    func paddedDays() -> [Date?] {
        guard let monthInterval = calendar.dateInterval(of: .month, for: currentMonth) else { return [] }
        let monthStart = monthInterval.start
        let weekdayOfFirst = calendar.component(.weekday, from: monthStart)
        let mondayOffset = (weekdayOfFirst + 5) % 7
        let daysInMonth = calendar.range(of: .day, in: .month, for: currentMonth)?.count ?? 30

        var days: [Date?] = Array(repeating: nil, count: mondayOffset)
        for day in 0..<daysInMonth {
            days.append(calendar.date(byAdding: .day, value: day, to: monthStart))
        }
        while days.count < 42 {
            days.append(nil)
        }
        return days
    }

    // MARK: - Entry Logic
    func deleteEntry(_ entry: WearEntry, context: ModelContext) {
        WearService.removeWear(entry, context: context)
        entryToDelete = nil
    }

    func entriesForSelectedDate(from wearEntries: [WearEntry]) -> [WearEntry] {
        wearEntries.filter { $0.date.isSameDay(as: selectedDate) }
    }
}
