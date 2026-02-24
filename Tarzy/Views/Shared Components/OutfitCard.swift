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
    
    // Init for Saved Outfits (list view grid)
    init(outfit: Outfit, showName: Bool = true, isCompact: Bool = true) {
        self.items = outfit.clothingItems
        self.name = outfit.name
        self.season = outfit.season
        self.occasion = outfit.occasion
        self.showName = showName
        self.isCompact = isCompact
    }
    
    // Init for Preview (finalize screen)
    init(items: [ClothingItem], name: String, showName: Bool = true, isCompact: Bool = false) {
        self.items = items
        self.name = name
        self.season = nil
        self.occasion = nil
        self.showName = showName
        self.isCompact = isCompact
    }
    
    private var organized: OrganizedOutfit {
        organizeOutfit(items)
    }
    
    // MARK: - Dynamic Sizes
    private var bodyWidth: CGFloat { isCompact ? 100 : 130 }
    private var sideWidth: CGFloat { isCompact ? 25 : 45 }
    private var itemHeight: CGFloat { isCompact ? 80 : 115 }
    private var shoeHeight: CGFloat { isCompact ? 45 : 65 }
    private var sideItemSize: CGFloat { isCompact ? 22 : 38 }
    private var imageAreaHeight: CGFloat { isCompact ? 180 : 270 }
    
    var body: some View {
            VStack(spacing: 0) {
                // MARK: - Image Area
                ZStack {
                    Color.gray.opacity(0.05)
                    
                    HStack(alignment: .center, spacing: isCompact ? 4 : 10) {
                        SideColumn(items: organized.leftAccessories, width: sideWidth, itemSize: sideItemSize)
                        
                        VStack(spacing: 2) {
                            if !organized.tops.isEmpty {
                                StackedImages(items: organized.tops, height: itemHeight)
                            }
                            if !organized.bottoms.isEmpty {
                                StackedImages(items: organized.bottoms, height: itemHeight)
                            }
                            if !organized.shoes.isEmpty {
                                StackedImages(items: organized.shoes, height: shoeHeight)
                            }
                        }
                        .frame(width: bodyWidth)
                        
                        SideColumn(items: organized.rightAccessories, width: sideWidth, itemSize: sideItemSize)
                    }
                }
                .frame(height: imageAreaHeight)
                .frame(maxWidth: .infinity)
                .clipped()
                
                // MARK: - Info Section
                if showName {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(name.isEmpty ? "Untitled Outfit" : name)
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .lineLimit(1)
                            .foregroundStyle(.primary)
                        
                        // Subtitles
                        HStack(spacing: 8) {
                            // Item Count
                            HStack(spacing: 2) {
                                Image(systemName: "tshirt")
                                Text("\(items.count)")
                            }
                            .foregroundStyle(.secondary)
                            
                            // Separator
                            if season != nil || occasion != nil {
                                Text("•")
                                    .foregroundStyle(.secondary)
                            }
                            
                            // Season Icon
                            if let season = season {
                                Image(systemName: season.icon)
                                    .foregroundStyle(season.color)
                            }
                            
                            // Occasion Icon
                            if let occasion = occasion {
                                Image(systemName: occasion.icon)
                                    .foregroundStyle(.blue)
                            }
                        }
                        .font(.caption)
                    }
                    .padding(10)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.systemBackground))
                }
            }
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .shadow(color: .black.opacity(0.1), radius: 4, y: 2)
        }
    
    // MARK: - Helpers
    struct OrganizedOutfit {
        var tops: [ClothingItem] = []
        var bottoms: [ClothingItem] = []
        var shoes: [ClothingItem] = []
        var leftAccessories: [ClothingItem] = []
        var rightAccessories: [ClothingItem] = []
    }
    
    func organizeOutfit(_ items: [ClothingItem]) -> OrganizedOutfit {
        var org = OrganizedOutfit()
        var accessories: [ClothingItem] = []
        
        for item in items {
            switch item.category {
            case .top, .outerwear, .dress: org.tops.append(item)
            case .bottom: org.bottoms.append(item)
            case .shoes: org.shoes.append(item)
            case .accessories: accessories.append(item)
            }
        }
        for (index, item) in accessories.enumerated() {
            if index % 2 == 0 { org.rightAccessories.append(item) }
            else { org.leftAccessories.append(item) }
        }
        return org
    }
}

// MARK: - Subviews (Unchanged)
struct StackedImages: View {
    let items: [ClothingItem]
    let height: CGFloat
    
    var body: some View {
        ZStack {
            ForEach(Array(items.enumerated()), id: \.element.id) { index, item in
                if let image = ImageService.shared.loadImage(filename: item.imagePath) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .frame(height: height)
                        .offset(x: CGFloat(index * 3), y: CGFloat(index * 3))
                }
            }
        }
        .frame(height: height)
        .frame(maxWidth: .infinity)
    }
}

struct SideColumn: View {
    let items: [ClothingItem]
    let width: CGFloat
    let itemSize: CGFloat
    
    var body: some View {
        VStack(spacing: 4) {
            ForEach(items) { item in
                if let image = ImageService.shared.loadImage(filename: item.imagePath) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .frame(width: itemSize, height: itemSize)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                        .shadow(color: .black.opacity(0.1), radius: 1)
                }
            }
            Spacer()
        }
        .frame(width: width)
    }
}
