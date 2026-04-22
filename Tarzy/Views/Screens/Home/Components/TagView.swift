// TagView.swift
// Tarzy

import SwiftUI

enum TagStyle {
    case neutral
    case green
    case warn
}

struct TagView: View {

    let text: String
    var style: TagStyle = .neutral

    var body: some View {
        Text(text)
            .font(.custom("DMSans-Bold", size: 10))
            .foregroundStyle(foregroundColor)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(backgroundColor)
            .clipShape(Capsule())
    }

    private var foregroundColor: Color {
        switch style {
        case .neutral: return Color.themeAccent
        case .green:   return Color.themeGreen
        case .warn:    return Color.themeWarn
        }
    }

    private var backgroundColor: Color {
        switch style {
        case .neutral: return Color.themeAccentSoft
        case .green:   return Color.themeGreenSoft
        case .warn:    return Color.themeWarnSoft
        }
    }
}
