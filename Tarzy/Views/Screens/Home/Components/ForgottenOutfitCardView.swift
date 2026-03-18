//
//  ForgottenOutfitCardView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 15.03.2026.
//

import SwiftUI

struct ForgottenOutfitCardView: View {

    let outfit: Outfit
    let onWearIt: () -> Void

    var body: some View {
        HStack(spacing: 12) {

            // left: thumbnail
            outfitThumbnail

            // body: outfit info
            VStack(alignment: .leading, spacing: 3) {
                Text(outfit.name)
                    .font(.custom("DMSans-SemiBold", size: 13))
                    .foregroundStyle(Color.themeText)

                if let days = outfit.daysSinceLastWorn {
                    Text("You haven't worn this in \(days) days")
                        .font(.custom("DMSans-Regular", size: 11))
                        .foregroundStyle(Color.themeTextSoft)
                }
            }

            Spacer()

            // right: button
            Button {
                onWearIt()
            } label: {
                Text("Wear it")
                    .font(.custom("DMSans-SemiBold", size: 11))
                    .foregroundStyle(Color.themeAccent)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.themeAccentSoft)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
        }
        .padding(14)
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .strokeBorder(Color.themeBorder, lineWidth: 1.5)
        )
    }

    // MARK: - Thumbnail
    private var outfitThumbnail: some View {
        Group {
            if let firstItem = outfit.clothingItems.first,
               let image = ImageService.shared.loadImage(filename: firstItem.imagePath) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                Image(systemName: "tshirt")
                    .font(.system(size: 18))
                    .foregroundStyle(Color.themeAccentMid)
            }
        }
        .frame(width: 44, height: 44)
        .background(Color.themeSurface2)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}
