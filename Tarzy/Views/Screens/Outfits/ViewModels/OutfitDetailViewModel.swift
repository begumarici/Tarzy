//
//  OutfitDetailViewModel.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 18.02.2026.
//

import SwiftUI
import SwiftData

@Observable
class OutfitDetailViewModel {

    // MARK: - State
    var showEditSheet = false

    // MARK: - Image
    func itemImage(for item: ClothingItem) -> UIImage? {
        ImageService.shared.loadImage(filename: item.imagePath)
    }

    // MARK: - Wear Management
    func logWear(outfit: Outfit, context: ModelContext) {
        WearService.addWear(to: outfit, date: Date(), context: context)
    }

    func undoTodaysWear(outfit: Outfit, context: ModelContext) {
        guard let todaysEntry = outfit.wearEntries.first(where: { $0.date.isToday }) else { return }
        WearService.removeWear(todaysEntry, context: context)
    }
}
