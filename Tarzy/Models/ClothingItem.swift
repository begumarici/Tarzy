//
//  ClothingItem.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 25.01.2026.
//

import Foundation
import SwiftData

@Model
final class ClothingItem {
    
    // MARK: - Properties
    var name: String
    var category: ClothingCategory
    var imagePath: String
    var createdAt: Date
    var season: Season?
    
    // var isFavorite: Bool
    // var notes: String?
    
    // MARK: - Computed Properties
    var usageCount: Int {
        outfits.count
    }
    
    var totalWearCount: Int {
        outfits.reduce(0) { $0 + $1.wearCount }
    }
    
    // MARK: - Relationships
    @Relationship(deleteRule: .nullify)
    var outfits: [Outfit]
    
    // MARK: - Initialization
    init(
        name: String,
        category: ClothingCategory,
        imagePath: String,
        season: Season? = nil
    ) {
        self.name = name
        self.category = category
        self.imagePath = imagePath
        self.createdAt = Date()
        self.season = season
        self.outfits = []
    }
}
