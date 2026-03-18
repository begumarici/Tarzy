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
        case .top: return .blue
        case .bottom: return .purple
        case .dress: return .pink
        case .outerwear: return .green
        case .shoes: return .orange
        case .accessories: return .yellow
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
        case .spring: return .green
        case .summer: return .yellow
        case .fall: return .orange
        case .winter: return .blue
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
        case .work: return .blue
        case .casual: return .green
        case .sport: return .orange
        case .formal: return .black
        case .party: return .pink
        case .special: return .purple
        }
    }
}
