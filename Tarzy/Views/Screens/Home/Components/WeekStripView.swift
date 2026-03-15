//
//  WeekStripView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 7.03.2026.
//

import SwiftUI

struct WeekStripView: View {
    let days: [WeekDay]
    let onDayTapped: (WeekDay) -> Void
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(days) { day in
                DayCellView(day: day)
                    .frame(maxWidth: .infinity)
                    .onTapGesture { onDayTapped(day) }
            }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 8)
    }
}

// MARK: - DayCellView
private struct DayCellView: View {
    let day: WeekDay

    var body: some View {
        VStack(spacing: 4) {
            ZStack {
                RoundedRectangle(cornerRadius: 11)
                    .fill(background)
                    .frame(width: 38, height: 38)
                    .overlay(
                        RoundedRectangle(cornerRadius: 11)
                            .strokeBorder(border, lineWidth: 1.5)
                    )

                if let item = day.topItem {
                    TopItemThumbnailView(item: item)
                        .frame(width: 28, height: 28)
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                } else {
                    Image(systemName: "plus")
                        .font(.system(size: day.isToday ? 13 : 11, weight: .medium))
                        .foregroundStyle(plusColor)
                }
            }

            Text(day.shortLabel)
                .font(.custom("DMSans-SemiBold", size: 10))
                .tracking(0.6)
                .foregroundStyle(labelColor)
        }
    }

    private var background: Color {
        if day.isToday          { return .themeAccent }
        if day.wearEntry != nil { return .themeAccentSoft }
        return .themeSurface
    }

    private var border: Color {
        if day.isToday          { return .themeAccent }
        if day.wearEntry != nil { return .themeAccentMid }
        return .themeBorder
    }

    private var plusColor: Color {
        if day.isToday { return .white }
        return Color.themeTextSoft.opacity(day.isInFuture ? 0.4 : 0.7)
    }

    private var labelColor: Color {
        day.isToday ? .themeAccent : .themeTextSoft
    }
}

// MARK: - TopItemThumbnailView
private struct TopItemThumbnailView: View {

    let item: ClothingItem

    var body: some View {
        if let image = ImageService.shared.loadImage(filename: item.imagePath) {
            Image(uiImage: image)
                .resizable()
                .scaledToFill()
        } else {
            Color.themeSurface2
        }
    }
}
