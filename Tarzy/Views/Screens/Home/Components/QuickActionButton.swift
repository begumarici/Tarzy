//
//  QuickActionButton.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 15.03.2026.
//

import SwiftUI

// "Add Clothing", "Create Outfit"
struct QuickActionButton: View {

    let icon: String
    let label: String
    let onTap: () -> Void

    var body: some View {
        Button {
            onTap()
        } label: {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(Color.themeAccent)
                    .frame(width: 28, height: 28)
                    .background(Color.themeAccentSoft)
                    .clipShape(RoundedRectangle(cornerRadius: 8))

                Text(label)
                    .font(.custom("DMSans-SemiBold", size: 12))
                    .foregroundStyle(Color.themeText)

                Spacer()
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(Color.themeSurface)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .strokeBorder(Color.themeBorder, lineWidth: 1.5)
            )
        }
    }
}
