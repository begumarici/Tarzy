//
//  CalendarViewModel.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 18.02.2026.
//

import Foundation
import Observation
import SwiftData

@Observable
final class CalendarViewModel {
    
    // MARK: - State
    /// 0 = this week, -1= last week, 1 = next week
    var weekOffset: Int = 0
    var selectedDate: Date = Date()
    
    // MARK: - Computed Properties
    var weekDates: [Date] {
        let startOfWeek = baseDate.startOfWeek
        return (0..<7).compactMap {
            Calendar.current.date(byAdding: .day, value: $0, to: startOfWeek)
        }
    }
    
    private var baseDate: Date {
        Calendar.current.date(
            byAdding: .weekOfYear,
            value: weekOffset,
            to: Date()
        ) ?? Date()
    }
    
    var weekTitle: String {
        let dates = weekDates
        guard let first = dates.first, let last = dates.last else { return "" }
        
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US")
        
        let sameMonth = Calendar.current.component(.month, from: first) ==
                        Calendar.current.component(.month, from: last)
        
        if sameMonth {
            formatter.dateFormat = "MMMM d"
            let firstStr = formatter.string(from: first)
            formatter.dateFormat = "d, yyyy"
            let lastStr = formatter.string(from: last)
            return "\(firstStr) – \(lastStr)"
        } else {
            formatter.dateFormat = "MMM d"
            let firstStr = formatter.string(from: first)
            formatter.dateFormat = "MMM d, yyyy"
            let lastStr = formatter.string(from: last)
            return "\(firstStr) – \(lastStr)"
        }
    }
    
    // MARK: - Navigation
    func goToPreviousWeek() {
        weekOffset -= 1
        selectedDate = Calendar.current.date(
            byAdding: .weekOfYear, value: -1, to: selectedDate
        ) ?? selectedDate
    }
    
    func goToNextWeek() {
        guard weekOffset < 0 else { return }
        weekOffset += 1
        selectedDate = Calendar.current.date(
            byAdding: .weekOfYear, value: 1, to: selectedDate
        ) ?? selectedDate
    }
    
    var isCurrentWeek: Bool {
        weekOffset == 0
    }
    
    // MARK: - Helpers
    func wearEntry(for date: Date, from entries: [WearEntry]) -> WearEntry? {
        entries.first { $0.date.isSameDay(as: date) }
    }

    func selectedDayEntries(from entries: [WearEntry]) -> [WearEntry] {
        entries.filter { $0.date.isSameDay(as: selectedDate) }
    }
    
    // MARK: - Stats
    func loggedDaysCount(from entries: [WearEntry]) -> Int {
        weekDates.filter { date in
            entries.contains { $0.date.isSameDay(as: date)}
        }.count
    }
    
    func mostWornOutfit(from entries: [WearEntry]) -> Outfit? {
        let weekEntries = entries.filter { entry in
            weekDates.contains { $0.isSameDay(as: entry.date)}
        }
        return weekEntries
            .map { $0.outfit }
            .max(by: { $0.wearCount < $1.wearCount })
    }
    
    func weeklyOutfitCount(from entries: [WearEntry]) -> Int {
        Set(entries
            .filter { entry in
                weekDates.contains { $0.isSameDay(as: entry.date) }
            }
            .map { $0.outfit.persistentModelID }
        ).count
    }
}
