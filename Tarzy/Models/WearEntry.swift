//
//  WearEntry.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 25.01.2026.
//

import Foundation
import SwiftData

@Model
final class WearEntry {

    // MARK: - Properties
    var date: Date
    var notes: String?
    
    // var photoPath: String?
    // var location: String?
    // var weather: String?
    // var rating: Int?
    
    // MARK: - Computed Properties
    var isToday: Bool {
        Calendar.current.isDateInToday(date)
    }
    
    var daysAgo: Int {
        Calendar.current.dateComponents([.day], from: date, to: Date()).day ?? 0
    }
    
    // MARK: - Relationship
    @Relationship(deleteRule: .nullify)
    var outfit: Outfit
    
    // MARK: - Initialization
    init(
        date: Date,
        outfit: Outfit,
        notes: String? = nil
    ) {
        self.date = date
        self.outfit = outfit
        self.notes = notes
    }
}
