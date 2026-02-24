//
//  WardrobeViewModel.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 25.01.2026.
//

import SwiftUI
import SwiftData

@Observable
class WardrobeViewModel {
    
    // MARK: - Properties
    var searchText = ""
    var selectedCategory: ClothingCategory?
    var selectedSeason: Season?
    var showingAddSheet = false
    
    // MARK: - Filtering Logic
    func filterItems(_ items: [ClothingItem]) -> [ClothingItem] {
        var filtered = items
        
        // filter by category
        if let category = selectedCategory {
            filtered = filtered.filter { $0.category == category }
        }
        
        // filter by season
        if let season = selectedSeason {
            filtered = filtered.filter { $0.season == season }
        }
        
        // filter by search text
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
}
