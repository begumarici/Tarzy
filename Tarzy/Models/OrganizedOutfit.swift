//
//  OrganizedOutfit.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 2.03.2026.
//

import Foundation

struct OrganizedOutfit {
    var outerwear: [ClothingItem] = []
    var tops: [ClothingItem] = []
    var bottoms: [ClothingItem] = []
    var shoes: [ClothingItem] = []
    var accessories: [ClothingItem] = []

    var hasDress: Bool {
        tops.first?.category == .dress
    }

    init(items: [ClothingItem]) {
        for item in items {
            switch item.category {
            case .outerwear:   outerwear.append(item)
            case .dress, .top: tops.append(item)
            case .bottom:      bottoms.append(item)
            case .shoes:       shoes.append(item)
            case .accessories: accessories.append(item)
            }
        }
    }
}
















































