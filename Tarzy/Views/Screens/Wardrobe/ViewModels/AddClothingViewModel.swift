//
//  AddClothingViewModel.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 25.01.2026.
//

import SwiftUI
import PhotosUI
import SwiftData
import Vision
import CoreImage
import CoreImage.CIFilterBuiltins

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
    
    // MARK: - Actions
    func loadPhoto(from newItem: PhotosPickerItem?) async {
        guard let newItem else { return }
        do {
            if let data = try await newItem.loadTransferable(type: Data.self),
               let image = UIImage(data: data) {
                await MainActor.run { isProcessingImage = true }
                let result = await removeBackground(from: image)
                await MainActor.run {
                    self.selectedImage = result
                    self.isProcessingImage = false
                }
            }
        } catch {
            await MainActor.run { isProcessingImage = false }
        }
    }

    private func removeBackground(from image: UIImage) async -> UIImage {
        let normalized = image.normalizedOrientation()
        guard let cgImage = normalized.cgImage else { return image }
        
        do {
            let request = VNGenerateForegroundInstanceMaskRequest()
            let handler = VNImageRequestHandler(cgImage: cgImage)
            try handler.perform([request])
            
            guard let result = request.results?.first else { return normalized }
            
            let maskPixelBuffer = try result.generateScaledMaskForImage(forInstances: result.allInstances, from: handler)
            return applyMask(maskPixelBuffer, to: normalized)
        } catch {
            return normalized
        }
    }
    
    private func applyMask(_ mask: CVPixelBuffer, to image: UIImage) -> UIImage {
        guard let ciImage = CIImage(image: image) else { return image }
        let maskCIImage = CIImage(cvPixelBuffer: mask)
        
        let scaleX = ciImage.extent.width / maskCIImage.extent.width
        let scaleY = ciImage.extent.height / maskCIImage.extent.height
        let scaledMask = maskCIImage.transformed(by: CGAffineTransform(scaleX: scaleX, y: scaleY))
        
        let filter = CIFilter.blendWithMask()
        filter.inputImage = ciImage
        filter.maskImage = scaledMask
        filter.backgroundImage = CIImage.empty()
        
        let context = CIContext()
        guard let outputCIImage = filter.outputImage,
              let cgImage = context.createCGImage(outputCIImage, from: ciImage.extent) else {
            return image
        }
        
        return UIImage(cgImage: cgImage)
    }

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

// MARK: - UIImage Orientation Extension
extension UIImage {
    func normalizedOrientation() -> UIImage {
        guard imageOrientation != .up else { return self }
        UIGraphicsBeginImageContextWithOptions(size, false, scale)
        draw(in: CGRect(origin: .zero, size: size))
        let normalized = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return normalized ?? self
    }
}
