//
//  ClothingItemCard.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 18.02.2026.
//

import SwiftUI

struct ClothingItemCard: View {
    let item: ClothingItem
    
    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Color.themeSurface2
                if let image = ImageService.shared.loadImage(filename: item.imagePath) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 200)
                } else {
                    Image(systemName: "photo")
                        .font(.largeTitle)
                        .foregroundStyle(Color.themeAccentMid)
                }
            }
            .frame(height: 230)
            .frame(maxWidth: .infinity)
            .clipped()

                VStack(alignment: .leading, spacing: 4) {
                    Text(item.name)
                        .font(.custom("DMSans-SemiBold", size: 14))
                        .lineLimit(1)
                        .foregroundStyle(Color.themeText)

                    HStack(spacing: 6) {
                        Text(item.category.rawValue)
                            .font(.custom("DMSans-Regular", size: 12))
                            .foregroundStyle(Color.themeTextSoft)

                        if let season = item.season {
                            Text("·")
                                .font(.custom("DMSans-Regular", size: 12))
                                .foregroundStyle(Color.themeTextSoft)
                            HStack(spacing: 3) {
                                Image(systemName: season.icon)
                                    .font(.system(size: 10))
                                Text(season.rawValue)
                                    .font(.custom("DMSans-Regular", size: 12))
                        }
                        .foregroundStyle(season.color)
                    }
                }
            }
                .padding(10)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.themeSurface)
        }
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .shadow(color: Color.themeText.opacity(0.06), radius: 4, y: 2)
    }
}
