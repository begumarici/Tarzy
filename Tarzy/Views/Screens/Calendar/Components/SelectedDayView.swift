//
//  SelectedDayView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 18.03.2026.
//

import SwiftUI
import SwiftData

struct SelectedDayView: View {
    let selectedDate: Date
    let entries: [WearEntry]
    let onLogTapped: () -> Void
    let onDelete: (WearEntry) -> Void

    var body: some View {
        VStack(spacing: 0) {

            // Day title + log button
            HStack {
                Text(selectedDate.formatted(date: .complete, time: .omitted))
                    .font(.custom("DMSans-SemiBold", size: 14))
                    .foregroundStyle(Color.themeTextSoft)

                Spacer()

                if !selectedDate.isInFuture {
                    Button {
                        onLogTapped()
                    } label: {
                        Label("Log Outfit", systemImage: "plus")
                            .font(.custom("DMSans-SemiBold", size: 12))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 7)
                            .background(Color.themeAccent)
                            .clipShape(Capsule())
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 12)

            // Outfits or empty state
            if entries.isEmpty {
                emptyState
            } else {
                VStack(spacing: 12) {
                    ForEach(entries) { entry in
                        outfitCard(entry: entry)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 12)
            }
        }
    }

    // MARK: - Outfit Card
    private func outfitCard(entry: WearEntry) -> some View {
        VStack(spacing: 0) {

            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 3) {
                    Text(entry.outfit.name)
                        .font(.custom("DMSans-SemiBold", size: 16))
                        .foregroundStyle(Color.themeText)
                    HStack(spacing: 6) {
                        if let season = entry.outfit.season {
                            TagView(text: season.rawValue, style: .green)
                        }
                        if let occasion = entry.outfit.occasion {
                            TagView(text: occasion.rawValue, style: .neutral)
                        }
                    }
                }
                Spacer()

                Button {
                    onDelete(entry)
                } label: {
                    Image(systemName: "trash")
                        .font(.system(size: 13))
                        .foregroundStyle(Color.themeTextSoft)
                        .frame(width: 30, height: 30)
                        .background(Color.themeSurface2)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
            .padding(16)

            Divider()

            OutfitBodyGridView(outfit: entry.outfit)
        }
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .strokeBorder(Color.themeBorder, lineWidth: 1.5)
        )
    }

    // MARK: - Empty State
    private var emptyState: some View {
        VStack(spacing: 10) {
            Image(systemName: "tshirt")
                .font(.system(size: 28))
                .foregroundStyle(Color.themeAccentMid)

            Text("No outfit logged")
                .font(.custom("DMSans-SemiBold", size: 14))
                .foregroundStyle(Color.themeText)

            Text("Tap 'Log Outfit' to add\nwhat you wore this day")
                .font(.custom("DMSans-Regular", size: 12))
                .foregroundStyle(Color.themeTextSoft)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 36)
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .strokeBorder(style: StrokeStyle(lineWidth: 1.5, dash: [6]))
                .foregroundStyle(Color.themeBorder)
        )
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
    }
}
