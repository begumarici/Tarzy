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

            HStack(spacing: 10) {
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
        VStack(alignment: .leading, spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(Color.themeAccent)

            Text(value)
                .font(.custom("DMSans-Bold", size: 22))
                .foregroundStyle(Color.themeText)

            Text(label)
                .font(.custom("DMSans-Regular", size: 11))
                .foregroundStyle(Color.themeTextSoft)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 14)
        .padding(.vertical, 14)
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .shadow(color: Color.themeText.opacity(0.07), radius: 6, x: 0, y: 2)
    }
}
