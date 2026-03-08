//
//  WeekDay.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 7.03.2026.
//

import Foundation

struct WeekDay: Identifiable {
    let id = UUID()
    let date: Date
    let shortLabel: String
    let isToday: Bool
    let isInFuture: Bool
    let wearEntry: WearEntry?

    var topItem: ClothingItem? {
        wearEntry?.outfit.clothingItems.first { $0.category == .top }
    }
}
