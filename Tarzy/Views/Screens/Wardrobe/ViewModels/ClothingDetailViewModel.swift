//
//  ClothingDetailViewModel.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 25.01.2026.
//

import SwiftUI

@Observable
class ClothingDetailViewModel {
    
    // MARK: - Properties
    let item: ClothingItem
    
    // UI State
    var showingEditSheet = false
    
    // MARK: - Computed Properties
    var itemImage: UIImage? {
        ImageService.shared.loadImage(filename: item.imagePath)
    }
    
    // MARK: - Init
    init(item: ClothingItem) {
        self.item = item
    }
}
