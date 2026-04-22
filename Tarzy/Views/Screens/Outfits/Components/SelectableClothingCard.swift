//
//  SelectableClothingCard.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 26.01.2026.
//

import SwiftUI

// 1. The Card in the Grid
struct SelectableClothingCard: View {
    let item: ClothingItem
    let isSelected: Bool
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            ClothingItemCard(item: item)
                .opacity(isSelected ? 0.6 : 1.0)
            
            if isSelected {
                Image(systemName: "checkmark.circle.fill")
                    .font(.title)
                    .foregroundStyle(.white)
                    .shadow(radius: 2)
                    .padding(8)
                    .background(Circle().fill(Color.themeAccent).padding(4))
                    .offset(x: 5, y: -5)
            }
        }
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(isSelected ? Color.themeAccent : Color.clear, lineWidth: 3)
        )
        .scaleEffect(isSelected ? 0.95 : 1.0)
    }
}
