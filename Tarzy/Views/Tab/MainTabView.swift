//
//  MainTabView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 25.01.2026.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            Tab("Outfits", systemImage: TabIcon.outfits) {
                OutfitListView()
            }
            Tab("Calendar", systemImage: TabIcon.calendar) {
                CalendarView()
            }
            Tab("Wardrobe", systemImage: TabIcon.wardrobe) {
                WardrobeView()
            }
        }
    }
}

#Preview {
    MainTabView()
}
