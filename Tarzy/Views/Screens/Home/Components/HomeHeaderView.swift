//
//  HomeHeaderView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 7.03.2026.
//

import SwiftUI

struct HomeHeaderView: View {
    let greeting: String
    let dateString: String
    let onAddClothing: () -> Void
    let onCreateOutfit: () -> Void
    
    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 2) {
                Text(dateString)
                    .font(.custom("DMSans-Semibold", size: 11))
                    .tracking(0.5)
                    .textCase(.uppercase)
                    .foregroundStyle(Color.themeTextSoft)
                Text(greeting)
                    .font(.custom("DMSans-Regular", size: 22))
                    .foregroundStyle(Color.themeText)
            }
            
            Spacer()
            
            Menu {
                Button { onAddClothing() } label: {
                    Label("Add Clothing", systemImage: "hanger")
                }
                Button { onCreateOutfit() } label: {
                    Label("Create Outfit", systemImage: "tshirt")
                }
            } label: {
                Image(systemName: "plus")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 34, height: 34)
                    .background(Color.themeAccent)
                    .clipShape(RoundedRectangle(cornerRadius: 11))
                    .shadow(color: Color.themeAccent.opacity(0.4), radius: 6, y: 3)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 12)
    }
}
