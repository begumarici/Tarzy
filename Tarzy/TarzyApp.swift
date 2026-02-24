//
//  TarzyApp.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 23.01.2026.
//

import SwiftUI
import SwiftData

@main
struct TarzyApp: App {
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .preferredColorScheme(.light)
        }
        .modelContainer(for: [
            ClothingItem.self,
            Outfit.self,
            WearEntry.self
        ])
    }
}
