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
                    .foregroundStyle(.white)
                Text("—")
                    .font(.custom("DMSans-SemiBold", size: 13))
                    .foregroundStyle(.white)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 7)
            .background(Color.themeAccent)
            .clipShape(Capsule())
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 12)
    }
}
