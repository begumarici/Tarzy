//
//  Color+Theme.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 7.03.2026.
//

import SwiftUI

extension Color {
    // Backgrounds
    static let themeBg       = Color(hex: "#F7F3EE")  // warm cream
    static let themeSurface  = Color(hex: "#FFFFFF")  // pure white cards
    static let themeSurface2 = Color(hex: "#EDE7DF")  // inner surfaces

    // Accent terracotta/amber
    static let themeAccent     = Color(hex: "#D4622A")  // bold terracotta
    static let themeAccentMid  = Color(hex: "#E8956A")  // medium
    static let themeAccentSoft = Color(hex: "#FAE5D8")  // very soft bg

    // Text
    static let themeText     = Color(hex: "#18130F")  // deep brown-black
    static let themeTextMid  = Color(hex: "#5A4A3F")  // readable mid
    static let themeTextSoft = Color(hex: "#9C8B82")  // placeholder/caption

    // Border
    static let themeBorder = Color(hex: "#D8CFC7")

    // Semantic
    static let themeGreen      = Color(hex: "#1E7A45")  // bold green
    static let themeGreenSoft  = Color(hex: "#D4EDE0")
    static let themeWarn       = Color(hex: "#C44B1A")  // bold warn
    static let themeWarnSoft   = Color(hex: "#FAE0D4")
    static let themeWarnBorder = Color(hex: "#E8956A")

    // Category colors
    static let themeCategoryTop         = Color(hex: "#2E8B57")  // sea green
    static let themeCategoryBottom      = Color(hex: "#2B6CB0")  // royal blue
    static let themeCategoryDress       = Color(hex: "#9B2C7E")  // magenta
    static let themeCategoryOuterwear   = Color(hex: "#7B4F2E")  // brown
    static let themeCategoryShoes       = Color(hex: "#C47A1E")  // amber
    static let themeCategoryAccessories = Color(hex: "#6B46A0")  // purple
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default: (a, r, g, b) = (1, 1, 1, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
