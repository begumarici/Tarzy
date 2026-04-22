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

                VStack(spacing: 6) {
                    
                    ZStack {
                        Circle()
                            .fill(cellBackground(isSelected: isSelected, isToday: isToday, hasEntry: entry != nil))
                            .frame(width: 40, height: 40)
                            .shadow(
                                color: isSelected ? Color.themeAccent.opacity(0.4) : .clear,
                                radius: 6, x: 0, y: 2
                            )
                        
                        if let entry = entry {
                            DayThumbnailView(outfit: entry.outfit)
                                .frame(width: 30, height: 30)
                                .clipShape(Circle())
                        } else {
                            Image(systemName: isToday && !isSelected ? "circle.fill" : "plus")
                                .font(.system(
                                    size: isToday && !isSelected ? 6 : 11,
                                    weight: .bold
                                ))
                                .foregroundStyle(
                                    isFuture ? Color.themeTextSoft.opacity(0.3)
                                    : isSelected ? .white
                                    : isToday ? Color.themeAccent
                                    : Color.themeTextSoft.opacity(0.6)
                                )
                        }
                    }
                    
                    Text(date.weekdayLabel)
                        .font(.custom("DMSans-Bold", size: 10))
                        .tracking(0.6)
                        .foregroundStyle(
                            isSelected || isToday
                            ? Color.themeAccent
                            : Color.themeTextSoft
                        )
                }
                .frame(maxWidth: .infinity)
                .opacity(isFuture ? 0.35 : 1)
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
        if isToday    { return Color.themeAccentSoft }
        return Color.themeSurface2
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
