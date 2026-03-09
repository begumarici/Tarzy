//
//  OutfitsSectionView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 8.03.2026.
//

import SwiftUI

struct OutfitsSectionView: View {

    let outfits: [Outfit]
    let onOutfitTapped: (Outfit) -> Void
    let onSeeAllTapped: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            SectionHeaderView(
                title: "My Outfits",
                actionLabel: outfits.isEmpty ? nil : "See all →",
                onActionTapped: outfits.isEmpty ? nil : onSeeAllTapped
            )

            if outfits.isEmpty {
                emptyState
            } else {
                horizontalScroll
            }
        }
    }

    // MARK: - Horizontal Scroll
    private var horizontalScroll: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .top, spacing: 12) {
                ForEach(outfits) { outfit in
                    OutfitCard(outfit: outfit, showName: true, isCompact: true)
                        .frame(width: 150)
                        .onTapGesture { onOutfitTapped(outfit) }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 8)
        }
    }

    // MARK: - Empty State
    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "tshirt")
                .font(.system(size: 32))
                .foregroundStyle(Color.themeAccentMid)

            Text("No outfits yet")
                .font(.custom("DMSans-SemiBold", size: 14))
                .foregroundStyle(Color.themeText)

            Text("Create your first outfit to see it here.")
                .font(.custom("DMSans-Regular", size: 12))
                .foregroundStyle(Color.themeTextSoft)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 36)
        .padding(.horizontal, 20)
    }
}
