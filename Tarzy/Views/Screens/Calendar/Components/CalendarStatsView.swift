//
//  CalendarStatsView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 18.03.2026.
//

import SwiftUI

struct CalendarStatsView: View {
    let loggedDays: Int
    let outfitsWorn: Int

    var body: some View {
        VStack(spacing: 0) {
            SectionHeaderView(title: "This Week")

            HStack(spacing: 8) {
                StatCard(icon: "calendar", value: "\(loggedDays)", label: "days logged")
                StatCard(icon: "tshirt", value: "\(outfitsWorn)", label: "outfits worn")
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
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
