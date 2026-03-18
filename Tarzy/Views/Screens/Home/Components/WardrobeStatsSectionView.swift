//
//  WardrobeStatsSectionView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 15.03.2026.
//

// WardrobeStatsSectionView.swift

import SwiftUI

struct WardrobeStatsSectionView: View {

    let clothingItems: [ClothingItem]
    let outfits: [Outfit]
    let wearEntries: [WearEntry]

    private var totalItems: Int {
        clothingItems.count
    }

    private var totalOutfits: Int {
        outfits.count
    }

    /// if there is more than one log on the same day, it counts as a single day
    private var totalDaysLogged: Int {
        Set(wearEntries.map {
            Calendar.current.startOfDay(for: $0.date)
        }).count
    }
    
    var body: some View {
        VStack(spacing: 0) {
            SectionHeaderView(title: "Wardrobe Stats")

            HStack(spacing: 8) {
                StatCard(icon: "tshirt", value: "\(totalItems)", label: "items")
                StatCard(icon: "sparkles", value: "\(totalOutfits)", label: "outfits")
                StatCard(icon: "calendar", value: "\(totalDaysLogged)", label: "days logged")
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 8)
        }
    }
}

// MARK: - StatCard
private struct StatCard: View {
    let icon: String
    let value: String
    let label: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(Color.themeAccentMid)

            Text(value)
                .font(.custom("DMSans-Bold", size: 20))
                .foregroundStyle(Color.themeText)

            Text(label)
                .font(.custom("DMSans-Regular", size: 10))
                .foregroundStyle(Color.themeTextSoft)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .strokeBorder(Color.themeBorder, lineWidth: 1.5)
        )
    }
}
