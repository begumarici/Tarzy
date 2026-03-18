//
//  HomeHeaderView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 7.03.2026.
//

import SwiftUI

struct HomeHeaderView: View {
    let greeting: String
    let dateString: String

    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 2) {
                // "MONDAY, MARCH 16"
                Text(dateString)
                    .font(.custom("DMSans-Semibold", size: 13))
                    .tracking(0.5)
                    .textCase(.uppercase)
                    .foregroundStyle(Color.themeTextSoft)
                // "Good morning"
                Text(greeting)
                    .font(.custom("DMSans-Regular", size: 26))
                    .foregroundStyle(Color.themeText)
            }

            Spacer()

            // TODO: coin system - placeholder
            HStack(spacing: 4) {
                Image(systemName: "circle.hexagongrid.fill")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Color.themeAccent)
                Text("—")
                    .font(.custom("DMSans-SemiBold", size: 13))
                    .foregroundStyle(Color.themeAccent)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Color.themeSurface)
            .clipShape(RoundedRectangle(cornerRadius: 9))
            .overlay(
                RoundedRectangle(cornerRadius: 9)
                    .strokeBorder(Color.themeBorder, lineWidth: 1.5)
            )
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 12)
    }
}
