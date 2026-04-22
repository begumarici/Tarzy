//
//  AddClothingViewModel.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 25.01.2026.
//

import SwiftUI
import PhotosUI
import SwiftData

@Observable
class AddClothingViewModel {
    
    // MARK: - Properties
    var name: String = ""
    var category: ClothingCategory = .top
    var season: Season? = nil
    var selectedPhoto: PhotosPickerItem?
    var selectedImage: UIImage?
    var itemToEdit: ClothingItem?
    var showingDeleteAlert = false
    var isProcessingImage = false
    var showingCamera = false
    
    // MARK: - Computed Properties
    var isEditMode: Bool {
        itemToEdit != nil
    }
    
    var navigationTitle: String {
        isEditMode ? "Edit Item" : "Add Item"
    }
    
    var canSave: Bool {
        if isEditMode {
            return !name.isEmpty
        } else {
            return selectedImage != nil && !name.isEmpty && !isProcessingImage
        }
    }
    
    // MARK: - Init
    init(item: ClothingItem? = nil) {
        self.itemToEdit = item
        if let item = item {
            self.name = item.name
            self.category = item.category
            self.season = item.season
        }
    }
    
    // MARK: - Image Processing
    func processImage(_ image: UIImage) async {
        await MainActor.run { isProcessingImage = true }

        // Background removal and Gemini analysis
        async let processedImage = ImageProcessingService.shared.removeBackground(from: image)
        async let analysis = GeminiService.shared.analyzeClothing(image: image)

        let (result, geminiResult) = await (processedImage, analysis)

        await MainActor.run {
            self.selectedImage = result
            if self.name.isEmpty, let geminiName = geminiResult?.name {
                self.name = geminiName
            }
            self.isProcessingImage = false
        }
    }

    func loadPhoto(from newItem: PhotosPickerItem?) async {
        guard let newItem else { return }
        do {
            if let data = try await newItem.loadTransferable(type: Data.self),
               let image = UIImage(data: data) {
                await MainActor.run { isProcessingImage = true }

                // Background removal and Gemini analysis
                async let processedImage = ImageProcessingService.shared.removeBackground(from: image)
                async let analysis = GeminiService.shared.analyzeClothing(image: image)

                let (result, geminiResult) = await (processedImage, analysis)

                await MainActor.run {
                    self.selectedImage = result
                    if self.name.isEmpty, let geminiName = geminiResult?.name {
                        self.name = geminiName
                    }
                    self.isProcessingImage = false
                }
            }
        } catch {
            await MainActor.run { isProcessingImage = false }
        }
    }

    // MARK: - Save / Update / Delete
    func saveItem(context: ModelContext, dismiss: DismissAction) {
        if isEditMode {
            updateExistingItem(context: context)
        } else {
            createNewItem(context: context)
        }
        dismiss()
    }
    
    private func updateExistingItem(context: ModelContext) {
        guard let item = itemToEdit else { return }
        
        item.name = name
        item.category = category
        item.season = season
        
        // only process image if user picked a NEW one
        if let newImage = selectedImage {
            // delete old one
            ImageService.shared.deleteImage(filename: item.imagePath)
            
            // save new one
            if let newImagePath = ImageService.shared.saveImage(newImage) {
                item.imagePath = newImagePath
            }
        }
        // swiftdata autosaves
    }
    
    private func createNewItem(context: ModelContext) {
        guard let image = selectedImage else { return }
        
        guard let imagePath = ImageService.shared.saveImage(image) else { return }
        
        let item = ClothingItem(
            name: name,
            category: category,
            imagePath: imagePath,
            season: season
        )
        context.insert(item)
    }
    
    func deleteItem(context: ModelContext) {
        guard let item = itemToEdit else { return }
        ImageService.shared.deleteImage(filename: item.imagePath)
        context.delete(item)
    }
}
