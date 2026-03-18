//
//  WeekStripView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 18.03.2026.
//

import SwiftUI

struct WeekStripView: View {
    let weekDates: [Date]
    let selectedDate: Date
    let wearEntries: [WearEntry]
    let onDateTapped: (Date) -> Void
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(weekDates, id: \.self) { date in
                let entry = wearEntries.first { $0.date.isSameDay(as: date) }
                let isSelected = date.isSameDay(as: selectedDate)
                let isToday = date.isToday
                let isFuture = date.isInFuture

                VStack(spacing: 4) {
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 11)
                            .fill(cellBackground(
                                isSelected: isSelected,
                                isToday: isToday,
                                hasEntry: entry != nil
                            ))
                            .frame(width: 38, height: 38)
                            .overlay(
                                RoundedRectangle(cornerRadius: 11)
                                    .strokeBorder(
                                        cellBorder(
                                            isSelected: isSelected,
                                            isToday: isToday,
                                            hasEntry: entry != nil
                                        ),
                                        lineWidth: 1.5
                                    )
                            )
                        
                        if let entry = entry {
                            DayThumbnailView(outfit: entry.outfit)
                                .frame(width: 28, height: 28)
                                .clipShape(RoundedRectangle(cornerRadius: 6))
                        } else {
                            Image(systemName: "plus")
                                .font(.system(
                                    size: isToday ? 13 : 11,
                                    weight: .medium
                                ))
                                .foregroundStyle(
                                    isFuture
                                    ? Color.themeTextSoft.opacity(0.3)
                                    : isSelected
                                    ? .white
                                    : Color.themeTextSoft.opacity(0.7)
                                )
                        }
                    }
                    
                    Text(date.weekdayLabel)
                        .font(.custom("DMSans-SemiBold", size: 10))
                        .tracking(0.6)
                        .foregroundStyle(
                            isSelected || isToday
                            ? Color.themeAccent
                            : Color.themeTextSoft
                        )
                }
                .frame(maxWidth: .infinity)
                .opacity(isFuture ? 0.4 : 1)
                .onTapGesture {
                    guard !isFuture else { return }
                    onDateTapped(date)
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 8)
    }
    
    // MARK: - Day Cell Helpers
    private func cellBackground(isSelected: Bool, isToday: Bool, hasEntry: Bool) -> Color {
        if isSelected { return Color.themeAccent }
        if hasEntry   { return Color.themeAccentSoft }
        if isToday    { return Color.themeAccentSoft}
        return Color.themeSurface
    }

    private func cellBorder(isSelected: Bool, isToday: Bool, hasEntry: Bool) -> Color {
        if isSelected { return Color.themeAccent }
        if isToday    { return Color.themeAccent }
        if hasEntry   { return Color.themeAccentMid }
        return Color.themeBorder
    }
}

// MARK: - DayThumbnailView
private struct DayThumbnailView: View {

    let outfit: Outfit

    private var firstItem: ClothingItem? {
        let organized = OrganizedOutfit(items: outfit.clothingItems)
        return organized.tops.first ?? organized.outerwear.first
    }

    var body: some View {
        Group {
            if let item = firstItem,
               let image = ImageService.shared.loadImage(filename: item.imagePath) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                Color.themeAccentSoft
            }
        }
    }
}
