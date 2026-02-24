//
//  OutfitListViewModel.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 26.01.2026.
//

import SwiftUI
import SwiftData

@Observable
class OutfitListViewModel {
    
    // MARK: - Properties
    var searchText: String = ""
    var selectedSeason: Season? = nil
    var selectedOccasion: Occasion? = nil
    
    var showingAddOutfitSheet = false
    
    // MARK: - Filtering Logic
    func filterOutfits(_ outfits: [Outfit]) -> [Outfit] {
        var filtered = outfits
        
        // 1. Search (Name)
        if !searchText.isEmpty {
            filtered = filtered.filter {
                $0.name.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        // 2. Filter by Season
        if let season = selectedSeason {
            filtered = filtered.filter { $0.season == season }
        }
        
        // 3. Filter by Occasion
        if let occasion = selectedOccasion {
            filtered = filtered.filter { $0.occasion == occasion }
        }
        
        return filtered
    }
    
    // MARK: - Actions
    func selectSeason(_ season: Season?) {
        if selectedSeason == season {
            selectedSeason = nil
        } else {
            selectedSeason = season
        }
    }
    
    func selectOccasion(_ occasion: Occasion?) {
        if selectedOccasion == occasion {
            selectedOccasion = nil
        } else {
            selectedOccasion = occasion
        }
    }
}
