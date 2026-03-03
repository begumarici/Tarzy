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
                Color(.systemGray6)
                if let image = ImageService.shared.loadImage(filename: item.imagePath) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 200)
                } else {
                    Image(systemName: "photo")
                        .font(.largeTitle)
                        .foregroundStyle(.secondary)
                }
            }
            .frame(height: 230)
            .frame(maxWidth: .infinity)
            .clipped()
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(item.name)
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .lineLimit(1)
                    
                    HStack(spacing: 6) {
                        Text(item.category.rawValue)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        
                        if let season = item.season {
                            Text("·")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            HStack(spacing: 3) {
                                Image(systemName: season.icon)
                                    .font(.system(size: 10))
                                Text(season.rawValue)
                                    .font(.caption)
                            }
                            .foregroundStyle(season.color)
                        }
                    }
                }
                .padding(10)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemBackground))
            }
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .shadow(color: .black.opacity(0.1), radius: 4, y: 2)
    }
}
