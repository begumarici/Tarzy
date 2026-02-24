//
//  LogWearViewModel.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 23.02.2026.
//

import SwiftUI
import SwiftData

@Observable
class LogWearViewModel {

    // MARK: - Computed
    func loggedOutfitIDs(from wearEntries: [WearEntry], for date: Date) -> Set<PersistentIdentifier> {
        let entriesForDate = wearEntries.filter { $0.date.isSameDay(as: date) }
        return Set(entriesForDate.map { $0.outfit.id })
    }

    // MARK: - Actions
    func logOutfit(_ outfit: Outfit, date: Date, context: ModelContext, dismiss: () -> Void) {
        WearService.addWear(to: outfit, date: date, context: context)
        dismiss()
    }
}












































































