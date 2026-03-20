//
//  Color+Theme.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 7.03.2026.
//

import SwiftUI

extension Color {
    static let themeBg = Color(hex: "FAF8F5")
    static let themeSurface = Color(hex: "FFFFFF")
    static let themeSurface2 = Color(hex: "F5F1EC")
    static let themeAccent = Color(hex: "C9A87C")
    static let themeAccentMid = Color(hex: "E8D5C4")
    static let themeAccentSoft = Color(hex: "F0E6D6")
    static let themeText = Color(hex: "2C2522")
    static let themeTextMid = Color(hex: "7A6E68")
    static let themeTextSoft = Color(hex: "B0A49C")
    static let themeBorder = Color(hex: "EDE8E3")
    static let themeGreen = Color(hex: "#5C7A5C")
    static let themeWarn = Color(hex: "#B5692A")
    static let themeWarnSoft = Color(hex: "#FDF0E6")
    static let themeWarnBorder = Color(hex: "#F0C9A0")
    static let themeGreenSoft = Color(hex: "#EBF2EB")
    
    // Category colors
    static let themeCategoryTop         = Color(hex: "#7B9E87")
    static let themeCategoryBottom      = Color(hex: "#7B8FA6")
    static let themeCategoryDress       = Color(hex: "#A67B8A")
    static let themeCategoryOuterwear   = Color(hex: "#8A7B6B")
    static let themeCategoryShoes       = Color(hex: "#A68B5B")
    static let themeCategoryAccessories = Color(hex: "#9B8EA6")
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
