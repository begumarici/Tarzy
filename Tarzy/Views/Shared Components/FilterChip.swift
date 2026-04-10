//
//  FilterChip.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 21.02.2026.
//

import SwiftUI

struct FilterChip: View {
    let title: String
    let icon: String?
    let isSelected: Bool
    let color: Color
    let action: () -> Void

    init(title: String, icon: String? = nil, isSelected: Bool, color: Color, action: @escaping () -> Void) {
        self.title = title
        self.icon = icon
        self.isSelected = isSelected
        self.color = color
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 5) {
                if let icon {
                    Image(systemName: icon)
                        .font(.system(size: 11, weight: .semibold))
                }
                Text(title)
                    .font(.custom("DMSans-SemiBold", size: 13))
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(isSelected ? color : Color.themeSurface2)
            .foregroundStyle(isSelected ? .white : Color.themeTextMid)
            .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}
