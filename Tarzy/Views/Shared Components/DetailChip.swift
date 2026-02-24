//
//  DetailChip.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 21.02.2026.
//

import SwiftUI

struct DetailChip: View {
    let icon: String?
    let title: String
    let color: Color

    init(icon: String? = nil, title: String, color: Color) {
        self.icon = icon
        self.title = title
        self.color = color
    }

    var body: some View {
        HStack(spacing: 6) {
            if let icon {
                Image(systemName: icon)
            }
            Text(title)
        }
        .font(.subheadline)
        .fontWeight(.medium)
        .foregroundStyle(color)
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .background(color.opacity(0.1))
        .clipShape(Capsule())
    }
}
