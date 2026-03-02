//
//  SlotView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 2.03.2026.
//

import SwiftUI

struct SlotView: View {
    let item: ClothingItem
    let extras: Int
    let isCompact: Bool

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            if let image = ImageService.shared.loadImage(filename: item.imagePath) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }

            if extras > 0 {
                Text("+\(extras)")
                    .font(.system(size: isCompact ? 8 : 11, weight: .bold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 4)
                    .padding(.vertical, 2)
                    .background(Color.black.opacity(0.55))
                    .clipShape(Capsule())
                    .padding(4)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
















































