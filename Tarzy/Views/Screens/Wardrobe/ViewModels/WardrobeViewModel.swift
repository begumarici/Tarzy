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
    
    // MARK: - Tab
    enum Tab {
        case wardrobe
        case outfits
    }
    
    // MARK: - Properties
    var selectedTab: Tab = .wardrobe
    var isFilterVisible: Bool = true
    var searchText = ""
    var selectedCategory: ClothingCategory? = nil
    var selectedSeason: Season? = nil
    var showAddClothingSheet: Bool = false
    var showAddOutfitSheet: Bool = false
    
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
    
    func toggleFilter() {
        withAnimation(.easeInOut(duration: 0.2)) {
            isFilterVisible.toggle()
        }
    }
    
    // MARK: - Actions
    func selectCategory(_ category: ClothingCategory?) {
        selectedCategory = selectedCategory == category ? nil : category
    }
    
    func selectSeason(_ season: Season?) {
        selectedSeason = selectedSeason == season ? nil : season
    }
    
    // MARK: - Tab Change
    func onTabChange() {
        selectedCategory = nil
        selectedSeason = nil
        searchText = ""
     //   isFilterVisible = true
    }
}
