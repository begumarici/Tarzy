//
//  ImageService.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 25.01.2026.
//

import UIKit

class ImageService {
    static let shared = ImageService()
    
    // MARK: - Configuration
    private let compressionQuality: CGFloat = 0.7
    private let maxImageDimension: CGFloat = 1024
    
    private init() {
        createImagesDirectoryIfNeeded()
    }
    
    // MARK: - Directory
    private var imagesDirectory: URL {
        let paths = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
        let documentsDirectory = paths[0]
        return documentsDirectory.appendingPathComponent("TarzyImages", isDirectory: true)
    }
    
    private func createImagesDirectoryIfNeeded() {
        if !FileManager.default.fileExists(atPath: imagesDirectory.path) {
            try? FileManager.default.createDirectory(
                at: imagesDirectory,
                withIntermediateDirectories: true
            )
        }
    }
    
    // MARK: - Save
    func saveImage(_ image: UIImage) -> String? {
        // resize 10mb -> 200kb
        let resizedImage = resizeImage(image)
        
        // Use PNG if image has transparency (background removed), JPEG otherwise
        let hasTransparency = imageHasTransparency(resizedImage)
        
        if hasTransparency {
            guard let imageData = resizedImage.pngData() else { return nil }
            let filename = "\(UUID().uuidString).png"
            let fileURL = imagesDirectory.appendingPathComponent(filename)
            do {
                try imageData.write(to: fileURL)
                return filename
            } catch {
                return nil
            }
        } else {
            guard let imageData = resizedImage.jpegData(compressionQuality: compressionQuality) else {
                return nil
            }
            let filename = "\(UUID().uuidString).jpg"
            let fileURL = imagesDirectory.appendingPathComponent(filename)
            do {
                try imageData.write(to: fileURL)
                return filename
            } catch {
                return nil
            }
        }
    }
    
    // MARK: - Load
    func loadImage(filename: String?) -> UIImage? {
        guard let filename = filename, !filename.isEmpty else {
            return nil
        }
        
        let fileURL = imagesDirectory.appendingPathComponent(filename)
        
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            return nil
        }
        
        return UIImage(contentsOfFile: fileURL.path)
    }
    
    // MARK: - Delete
    func deleteImage(filename: String?) {
        guard let filename = filename, !filename.isEmpty else {
            return
        }
        
        let fileURL = imagesDirectory.appendingPathComponent(filename)
        try? FileManager.default.removeItem(at: fileURL)
    }
    
    // MARK: - Update
    func updateImage(oldFilename: String?, newImage: UIImage) -> String? {
        deleteImage(filename: oldFilename)
        return saveImage(newImage)
    }
    
    // MARK: - Helpers
    private func imageHasTransparency(_ image: UIImage) -> Bool {
        guard let cgImage = image.cgImage else { return false }
        let alpha = cgImage.alphaInfo
        return alpha == .first || alpha == .last || alpha == .premultipliedFirst || alpha == .premultipliedLast
    }
    
    private func resizeImage(_ image: UIImage) -> UIImage {
        let size = image.size
        
        if size.width <= maxImageDimension && size.height <= maxImageDimension {
            return image
        }
        
        // protect aspect ratio
        let ratio = size.width / size.height
        var newSize: CGSize
        
        if size.width > size.height {
            // horizontal image
            newSize = CGSize(width: maxImageDimension, height: maxImageDimension / ratio)
        } else {
            // vertical image
            newSize = CGSize(width: maxImageDimension * ratio, height: maxImageDimension)
        }
        
        // resize
        UIGraphicsBeginImageContextWithOptions(newSize, false, 1.0)
        image.draw(in: CGRect(origin: .zero, size: newSize))
        let resizedImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return resizedImage ?? image
    }
}
