//
//  OutfitCard.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 26.01.2026.
//

import SwiftUI

struct OutfitCard: View {
    let items: [ClothingItem]
    let name: String
    let season: Season?
    let occasion: Occasion?
    let showName: Bool
    let isCompact: Bool
    let canvasImagePath: String?
    
    // Init for Saved Outfits (list view grid)
    init(outfit: Outfit, showName: Bool = true, isCompact: Bool = true) {
        self.items = outfit.clothingItems
        self.name = outfit.name
        self.season = outfit.season
        self.occasion = outfit.occasion
        self.showName = showName
        self.isCompact = isCompact
        self.canvasImagePath = outfit.canvasImagePath
    }
    
    // Init for Preview (finalize screen)
    init(items: [ClothingItem], name: String, showName: Bool = true, isCompact: Bool = false) {
        self.items = items
        self.name = name
        self.season = nil
        self.occasion = nil
        self.showName = showName
        self.isCompact = isCompact
        self.canvasImagePath = nil
    }
    
    // MARK: - Layout Constants
    private var imageAreaHeight: CGFloat { isCompact ? 230 : 340 }
    private var slotSpacing: CGFloat { isCompact ? -20 : -35 }
    private var accSize: CGFloat { isCompact ? 45 : 65 }
    private var centerClearWidth: CGFloat { isCompact ? 40 : 70 }
    
    // MARK: - Computed
    private var organized: OrganizedOutfit {
        OrganizedOutfit(items: items)
    }
    
    private var rowCount: Int {
        var count = 0
        if !organized.outerwear.isEmpty { count += 1 }
        if !organized.tops.isEmpty { count += 1 }
        if !organized.bottoms.isEmpty && organized.tops.first?.category != .dress { count += 1 }
        if !organized.shoes.isEmpty { count += 1 }
        return max(count, 1)
    }
    
    private var rowHeight: CGFloat {
        imageAreaHeight / CGFloat(rowCount)
    }
    
    // MARK: - Body
    var body: some View {
        VStack(spacing: 0) {

            if let path = canvasImagePath,
               let img = ImageService.shared.loadImage(filename: path) {
                Image(uiImage: img)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
            } else {
                ZStack {
                    Color.themeSurface2
                    clothingStack
                        .padding(.vertical, isCompact ? 15 : 20)
                        .scaleEffect(isCompact ? 1.15 : 1.1)
                }
                .frame(height: imageAreaHeight)
                .frame(maxWidth: .infinity)
                .clipped()
                .overlay { accessoriesOverlay }
            }

            if showName { infoSection }
        }
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .shadow(color: Color.themeText.opacity(0.06), radius: 8, y: 2)
    }
    
    // MARK: - Subviews
    private var clothingStack: some View {
        let hasDress = organized.tops.first?.category == .dress

        // Her kategori için gerçekçi yükseklik oranları
        let totalParts: CGFloat = {
            var parts: CGFloat = 0
            if !organized.outerwear.isEmpty { parts += 2.2 }
            if !organized.tops.isEmpty      { parts += hasDress ? 3.5 : 1.8 }
            if !organized.bottoms.isEmpty && !hasDress { parts += 2.5 }
            if !organized.shoes.isEmpty     { parts += 1.0 }
            return max(parts, 1)
        }()

        let unit = (imageAreaHeight - (isCompact ? 30 : 40)) / totalParts

        return VStack(spacing: slotSpacing) {
            if let item = organized.outerwear.first {
                SlotView(item: item, extras: organized.outerwear.count - 1, isCompact: isCompact)
                    .frame(height: unit * 2.2).zIndex(3)
            }
            if let item = organized.tops.first {
                SlotView(item: item, extras: organized.tops.count - 1, isCompact: isCompact)
                    .frame(height: unit * (hasDress ? 3.5 : 1.8)).zIndex(2)
            }
            if let item = organized.bottoms.first, !hasDress {
                SlotView(item: item, extras: organized.bottoms.count - 1, isCompact: isCompact)
                    .frame(height: unit * 2.5).zIndex(1)
            }
            if let item = organized.shoes.first {
                SlotView(item: item, extras: organized.shoes.count - 1, isCompact: isCompact)
                    .frame(height: unit * 1.0).zIndex(0)
            }
        }
    }
    
    private var accessoriesOverlay: some View {
        HStack(spacing: isCompact ? 12 : 20) {
            // Left accessory
            if let acc = organized.accessories.first {
                SlotView(item: acc, extras: 0, isCompact: isCompact)
                    .frame(width: accSize, height: accSize)
            } else {
                Color.clear.frame(width: accSize)
            }
            
            // Center spacer
            Color.clear.frame(width: centerClearWidth)
            
            // Right accessory
            if organized.accessories.count > 1 {
                SlotView(item: organized.accessories[1], extras: organized.accessories.count - 2, isCompact: isCompact)
                    .frame(width: accSize, height: accSize)
            } else {
                Color.clear.frame(width: accSize)
            }
        }
    }
    
    private var infoSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(name.isEmpty ? "Untitled Outfit" : name)
                .font(.custom("DMSans-SemiBold", size: 15))
                .lineLimit(1)
                .foregroundStyle(Color.themeText)
            
            HStack(spacing: 8) {
                HStack(spacing: 2) {
                    Image(systemName: "tshirt")
                    Text("\(items.count)")
                }
                .foregroundStyle(Color.themeTextSoft)
                
                if season != nil || occasion != nil {
                    Text("•").foregroundStyle(Color.themeTextSoft)
                }
                if let season = season {
                    Image(systemName: season.icon).foregroundStyle(season.color)
                }
                if let occasion = occasion {
                    Image(systemName: occasion.icon).foregroundStyle(occasion.color)
                }
            }
            .font(.custom("DMSans-Regular", size: 13))
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.themeSurface)
    }
}
