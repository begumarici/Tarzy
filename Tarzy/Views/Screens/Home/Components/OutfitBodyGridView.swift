//
//  OutfitBodyGridView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 15.03.2026.
//

import SwiftUI

struct OutfitBodyGridView: View {
    let outfit: Outfit
    
    /// group clothes by category: outwear, tops, bottoms, shoes, accessories
    private var organized: OrganizedOutfit {
        OrganizedOutfit(items: outfit.clothingItems)
    }
    
    private var displayItems: [ClothingItem] {
        let all = organized.outerwear + organized.tops + organized.bottoms + organized.shoes + organized.accessories
        return Array(all.prefix(4))
    }
    
    var body: some View {
        if displayItems.isEmpty {
            emptyGrid
        } else {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 1) {
                    ForEach(displayItems) { item in
                        ClothingItemCell(item: item)
                            .frame(width: itemWidth, height: 120)
                    }
                }
            }
            .background(Color.themeBorder)
            .frame(height: 120)
        }
    }

    private var itemWidth: CGFloat {
        let screenWidth = UIScreen.main.bounds.width - 40
        if displayItems.count <= 2 {
            return (screenWidth - 1) / 2
        } else {
            return (screenWidth - 1) / 2.4
        }
    }
    
    private var emptyGrid: some View {
        Color.themeSurface2
            .frame(height: 120)
            .overlay(
                Image(systemName: "tshirt")
                    .foregroundStyle(Color.themeAccentMid)
            )
    }
    
    // MARK: - ClothingItemCell
    private struct ClothingItemCell: View {
        
        let item: ClothingItem
        
        var body: some View {
            ZStack {
                Color.themeSurface2
                
                if let image = ImageService.shared.loadImage(filename: item.imagePath) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .padding(8)
                } else {
                    Image(systemName: "tshirt")
                        .font(.system(size: 28))
                        .foregroundStyle(Color.themeAccentMid)
                }
                
                VStack {
                    Spacer()
                    Text(item.name)
                        .font(.custom("DMSans-SemiBold", size: 9))
                        .foregroundStyle(Color.themeText)
                        .lineLimit(1)
                        .padding(.horizontal, 6)
                        .padding(.bottom, 6)
                }
            }
        }
    }
}
