//
//  ClothingDetailViewModel.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 25.01.2026.
//

import SwiftUI
import SwiftData

@Observable
class ClothingDetailViewModel {
    
    // MARK: - Properties
    let item: ClothingItem
    
    // UI State
    var showingEditSheet = false
    var showingDeleteAlert = false
    
    // MARK: - Computed Properties
    var itemImage: UIImage? {
        ImageService.shared.loadImage(filename: item.imagePath)
    }
    
    // MARK: - Init
    init(item: ClothingItem) {
        self.item = item
    }
    
    // MARK: - Actions
    func deleteItem(context: ModelContext, dismiss: DismissAction) {
        // delete the actual image from the disk
        ImageService.shared.deleteImage(filename: item.imagePath)
        
        // delete the record from SwiftData
        context.delete(item)
        
        dismiss()
    }
}
