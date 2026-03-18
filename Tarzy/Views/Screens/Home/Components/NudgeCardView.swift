//
//  NudgeCardView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 15.03.2026.
//

import SwiftUI

struct NudgeCardView: View {
    let message: String // "Add 3 more outfits so I can start suggesting what to wear"

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "lightbulb.fill")
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(Color.themeWarn)

            Text(message)
                .font(.custom("DMSans-Medium", size: 12))
                .foregroundStyle(Color.themeWarn)
                .lineLimit(2)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.themeWarnSoft)
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .strokeBorder(Color.themeWarnBorder, lineWidth: 1.5)
        )
    }
}
