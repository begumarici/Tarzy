//
//  AddOutfitViewModel.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 26.01.2026.
//

import SwiftUI
import SwiftData
import UIKit

@Observable
class AddOutfitViewModel {
    
    // MARK: - Properties
    var name: String = ""
    var selectedItems: Set<ClothingItem> = []
    var season: Season?
    var occasion: Occasion?
    var canvasSnapshot: UIImage? = nil
    
    var selectedCategory: ClothingCategory?
    var selectedSeason: Season?
    var searchText: String = ""
    
    // MARK: - Computed Properties
    var canSave: Bool {
        !name.isEmpty && !selectedItems.isEmpty
    }
    
    // MARK: - Logic
    func filterItems(_ items: [ClothingItem]) -> [ClothingItem] {
        var filtered = items
        
        // Filter by Category
        if let category = selectedCategory {
            filtered = filtered.filter { $0.category == category }
        }
        
        // Filter by Season
        if let season = selectedSeason {
            filtered = filtered.filter { $0.season == season }
        }
        
        // Filter by Search Text
        if !searchText.isEmpty {
            filtered = filtered.filter {
                $0.name.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        return filtered
    }
    
    // MARK: - Actions
    func selectCategory(_ category: ClothingCategory?) {
        if selectedCategory == category {
            selectedCategory = nil
        } else {
            selectedCategory = category
        }
    }
    
    func selectSeason(_ season: Season?) {
        if selectedSeason == season {
            selectedSeason = nil
        } else {
            selectedSeason = season
        }
    }
    
    func toggleSelection(_ item: ClothingItem) {
        if selectedItems.contains(item) {
            selectedItems.remove(item)
        } else {
            selectedItems.insert(item)
        }
    }
    
    func saveOutfit(context: ModelContext) {
        let outfit = Outfit(name: name, season: season, occasion: occasion)
        outfit.clothingItems = Array(selectedItems)
        
        if let snapshot = canvasSnapshot {
            outfit.canvasImagePath = ImageService.shared.saveImage(snapshot)
        }
        
        context.insert(outfit)
    }
}
