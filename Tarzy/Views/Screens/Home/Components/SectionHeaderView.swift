//
//  SectionHeaderView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 7.03.2026.
//

import SwiftUI

struct SectionHeaderView: View {
    
    // "My Outfits", "Wardrobe Stats"
    let title: String
    
    // "See all →" optional right button
    var actionLabel: String? = nil
    var onActionTapped: (() -> Void)? = nil

    var body: some View {
        HStack {
            Text(title)
                .font(.custom("DMSans-SemiBold", size: 17))
                .foregroundStyle(Color.themeText)

            Spacer()

            if let label = actionLabel, let action = onActionTapped {
                Button(label, action: action)
                    .font(.custom("DMSans-Medium", size: 15))
                    .foregroundStyle(Color.themeAccent)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 14)
        .padding(.bottom, 8)
    }
}
