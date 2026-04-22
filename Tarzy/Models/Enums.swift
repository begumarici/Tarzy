//
//  Enums.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 25.01.2026.
//

import Foundation
import SwiftUI

// MARK: - Clothing Category
enum ClothingCategory: String, Codable, CaseIterable {
    case top = "Top"
    case bottom = "Bottom"
    case dress = "Dress"
    case outerwear = "Outerwear"
    case shoes = "Shoes"
    case accessories = "Accessories"

    var color: Color {
        switch self {
        case .top:         return Color.themeCategoryTop
        case .bottom:      return Color.themeCategoryBottom
        case .dress:       return Color.themeCategoryDress
        case .outerwear:   return Color.themeCategoryOuterwear
        case .shoes:       return Color.themeCategoryShoes
        case .accessories: return Color.themeCategoryAccessories
        }
    }
}

// MARK: - Season
enum Season: String, Codable, CaseIterable {
    case spring = "Spring"
    case summer = "Summer"
    case fall = "Fall"
    case winter = "Winter"

    var icon: String {
        switch self {
        case .spring: return "leaf.fill"
        case .summer: return "sun.max.fill"
        case .fall: return "cloud.drizzle.fill"
        case .winter: return "snowflake"
        }
    }

    var color: Color {
        switch self {
        case .spring: return Color.themeCategoryTop
        case .summer: return Color.themeAccent
        case .fall:   return Color.themeWarn
        case .winter: return Color.themeCategoryBottom
        }
    }
    
    static var current: Season {
        let month = Calendar.current.component(.month, from: Date())
        switch month {
        case 3...5: return .spring
        case 6...8: return .summer
        case 9...11: return .fall
        default: return .winter
        }
    }
}

// MARK: - Occasion
enum Occasion: String, Codable, CaseIterable {
    case work = "Work"
    case casual = "Casual"
    case sport = "Sport"
    case formal = "Formal"
    case party = "Party"
    case special = "Special Event"

    var icon: String {
        switch self {
        case .work: return "briefcase.fill"
        case .casual: return "house.fill"
        case .sport: return "figure.run"
        case .formal: return "person.crop.rectangle.fill"
        case .party: return "party.popper.fill"
        case .special: return "star.fill"
        }
    }

    var color: Color {
        switch self {
        case .work:    return Color.themeTextMid
        case .casual:  return Color.themeCategoryTop
        case .sport:   return Color.themeWarn
        case .formal:  return Color.themeText
        case .party:   return Color.themeCategoryDress
        case .special: return Color.themeAccent
        }
    }
}
