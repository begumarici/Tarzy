//
//  HomeViewModel.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 7.03.2026.
//

import Foundation
import Observation

@Observable
final class HomeViewModel {
    
    // MARK: - Header
    var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 6..<12: return "Good morning"
        case 12..<17: return "Good afternoon"
        case 17..<22: return "Good evening"
        default: return "Good night"
        }
    }
    
    var dateString: String {
        Date().dateString
    }
    
    // MARK: - Week Strip
    var wearEntries: [WearEntry] = []
    var weekDays: [WeekDay] {
        Date().weekDates.map { date in
            WeekDay(
                date: date,
                shortLabel: date.weekdayLabel,
                isToday: date.isToday,
                isInFuture: date > Date() && !date.isToday,
                wearEntry: wearEntries.first { $0.date.isSameDay(as: date) }
            )
        }
    }
    
    // MARK: - Outfits
    var outfits: [Outfit] = []
    
    // MARK: - Sync
    func update(wearEntries: [WearEntry], outfits: [Outfit]) {
        self.wearEntries = wearEntries
        self.outfits = outfits
    }
}
