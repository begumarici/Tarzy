//
//  WearService.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 23.02.2026.
//

import Foundation
import SwiftData

struct WearService {

    // MARK: - Add
    static func addWear(to outfit: Outfit, date: Date, context: ModelContext) {
        let entry = WearEntry(date: date, outfit: outfit)
        context.insert(entry)
        outfit.wearCount += 1
        if outfit.lastWornDate == nil || date > outfit.lastWornDate! {
            outfit.lastWornDate = date
        }
        
        try? context.save()
    }

    // MARK: - Remove
    static func removeWear(_ entry: WearEntry, context: ModelContext) {
        let outfit = entry.outfit
        context.delete(entry)
        outfit.wearCount = max(0, outfit.wearCount - 1)
        outfit.lastWornDate = outfit.wearEntries
            .filter { $0.id != entry.id }
            .sorted { $0.date > $1.date }
            .first?.date
        
        try? context.save()
    }
}
