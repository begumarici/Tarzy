//
//  FilterScrollView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 2.03.2026.
//

import SwiftUI

struct FilterScrollView<T: Hashable>: View {
    let items: [T]
    let selectedItem: T?
    
    let allTitle: String
    let allIcon: String
    let onSelectAll: () -> Void
    
    let itemTitle: (T) -> String
    let itemIcon: (T) -> String?
    let itemColor: (T) -> Color
    let onSelectItem: (T) -> Void
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                
                // all button
                FilterChip(title: allTitle,
                           icon: allIcon,
                           isSelected: selectedItem == nil,
                           color: Color.themeTextMid
                ) {
                    onSelectAll()
                }
                
                // dynamic filter buttons
                ForEach(items, id: \.self) { item in
                    FilterChip(title: itemTitle(item),
                               icon: itemIcon(item) ?? "",
                               isSelected: selectedItem == item,
                               color: itemColor(item)
                    ) {
                        onSelectItem(item)
                    }
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 10)
        }
    }
}
