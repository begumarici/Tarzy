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
        HStack(spacing: 12) {
            Image(systemName: "lightbulb.fill")
                .font(.system(size: 16, weight: .medium))
                .foregroundStyle(.white)
                .frame(width: 32, height: 32)
                .background(Color.themeWarn)
                .clipShape(Circle())

            Text(message)
                .font(.custom("DMSans-Medium", size: 13))
                .foregroundStyle(Color.themeWarn)
                .lineLimit(2)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.themeWarnSoft)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
