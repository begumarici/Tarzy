//
//  CheckerboardPattern.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 2.03.2026.
//

import SwiftUI

struct CheckerboardPattern: View {
    var body: some View {
        Canvas { context, size in
            let tileSize: CGFloat = 10
            let cols = Int(size.width / tileSize) + 1
            let rows = Int(size.height / tileSize) + 1
            for row in 0..<rows {
                for col in 0..<cols {
                    let isLight = (row + col) % 2 == 0
                    let color: Color = isLight ? Color(.systemGray5) : Color(.systemGray4)
                    let rect = CGRect(x: CGFloat(col) * tileSize, y: CGFloat(row) * tileSize,
                                     width: tileSize, height: tileSize)
                    context.fill(Path(rect), with: .color(color))
                }
            }
        }
    }
}
