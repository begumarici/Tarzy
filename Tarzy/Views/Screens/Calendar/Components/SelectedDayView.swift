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
                            .font(.custom("DMSans-Bold", size: 12))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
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
                VStack(alignment: .leading, spacing: 4) {
                    Text(entry.outfit.name)
                        .font(.custom("DMSans-Bold", size: 16))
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
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(Color.themeWarn)
                        .frame(width: 32, height: 32)
                        .background(Color.themeWarnSoft)
                        .clipShape(Circle())
                }
            }
            .padding(16)

            Divider()

            OutfitBodyGridView(outfit: entry.outfit)
        }
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: Color.themeText.opacity(0.09), radius: 10, x: 0, y: 3)
    }

    // MARK: - Empty State
    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "tshirt")
                .font(.system(size: 32))
                .foregroundStyle(Color.themeAccentMid)

            Text("No outfit logged")
                .font(.custom("DMSans-Bold", size: 15))
                .foregroundStyle(Color.themeText)

            Text("Tap 'Log Outfit' to add\nwhat you wore this day")
                .font(.custom("DMSans-Regular", size: 13))
                .foregroundStyle(Color.themeTextSoft)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: Color.themeText.opacity(0.07), radius: 8, x: 0, y: 2)
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
    }
}
