//
//  ImageProcessingService.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 2.03.2026.
//

import UIKit
import Vision
import CoreImage
import CoreImage.CIFilterBuiltins

class ImageProcessingService {
    static let shared = ImageProcessingService()
    
    private let ciContext = CIContext()
    
    private init() {}
    
    // MARK: - Background Removal
    func removeBackground(from image: UIImage) async -> UIImage {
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
            print("background removal failed: \(error.localizedDescription)")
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
        
        guard let outputCIImage = filter.outputImage,
              let cgImage = ciContext.createCGImage(outputCIImage, from: ciImage.extent) else {
            return image
        }
        
        return UIImage(cgImage: cgImage)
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
