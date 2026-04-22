//
//  Outfit.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 25.01.2026.
//

import Foundation
import SwiftData

@Model
final class Outfit {

    // MARK: - Properties
    var name: String
    var createdAt: Date

    var season: Season?
    var occasion: Occasion?

    var wearCount: Int
    var lastWornDate: Date?
    var canvasImagePath: String?

    // MARK: - Relationships
    @Relationship(deleteRule: .nullify, inverse: \ClothingItem.outfits)
    var clothingItems: [ClothingItem]

    @Relationship(deleteRule: .cascade, inverse: \WearEntry.outfit)
    var wearEntries: [WearEntry]

    // MARK: - Initialization
    init(
        name: String,
        season: Season? = nil,
        occasion: Occasion? = nil
    ) {
        self.name = name
        self.createdAt = Date()
        self.season = season
        self.occasion = occasion
        self.wearCount = 0
        self.lastWornDate = nil
        self.canvasImagePath = nil
        self.clothingItems = []
        self.wearEntries = []
    }

    // MARK: - Computed Properties
    var itemCount: Int {
        clothingItems.count
    }

    var isWornToday: Bool {
        wearEntries.contains { Calendar.current.isDateInToday($0.date) }
    }

    var daysSinceLastWorn: Int? {
        guard let lastWorn = lastWornDate else { return nil }
        return Calendar.current.dateComponents([.day], from: lastWorn, to: Date()).day
    }
}
