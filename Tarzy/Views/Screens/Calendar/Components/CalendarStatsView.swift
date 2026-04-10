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

            HStack(spacing: 10) {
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
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .shadow(color: Color.themeText.opacity(0.07), radius: 6, x: 0, y: 2)
    }
}
