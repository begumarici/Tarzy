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
            HStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 32, height: 32)
                    .background(Color.themeAccent)
                    .clipShape(RoundedRectangle(cornerRadius: 8))

                Text(label)
                    .font(.custom("DMSans-SemiBold", size: 13))
                    .foregroundStyle(Color.themeText)

                Spacer()
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background(Color.themeSurface)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .shadow(color: Color.themeText.opacity(0.08), radius: 6, x: 0, y: 2)
        }
    }
}
