//
//  TodayCardView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 15.03.2026.
//

import SwiftUI

struct TodayCardView: View {
    
    let todayState: HomeViewModel.TodayState
    let onWearIt: (Outfit) -> Void
    let onShowAnother: () -> Void
    let onChangeTapped: () -> Void
    
    var body: some View {
        switch todayState {
        case .suggestion(let outfit):
            suggestionCard(outfit: outfit)
        case .confirmed(let outfit):
            confirmedCard(outfit: outfit)
        case .noOutfits:
            noOutfitsCard
        }
    }
    
    // MARK: - Suggestion Card
    private func suggestionCard(outfit: Outfit) -> some View {
        VStack(spacing: 0) {
            
            // header: outfit info
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 2) {
                    Label("Suggested for today", systemImage: "sparkles")
                        .font(.custom("DMSans-SemiBold", size: 10))
                        .foregroundStyle(Color.themeAccentMid)
                        .textCase(.uppercase)
                        .tracking(0.8)
                    Text(outfit.name)
                        .font(.custom("DMSans-SemiBold", size: 16))
                        .foregroundStyle(Color.themeText)
                }
                Spacer()
                
                // right top corner: season and occasion tags
                VStack(alignment: .trailing, spacing: 4) {
                    if let season = outfit.season {
                        TagView(text: season.rawValue, style: .green)
                    }
                    if let occasion = outfit.occasion {
                        TagView(text: occasion.rawValue, style: .neutral)
                    }
                }
            }
            .padding(16)
            
            Divider()
            
            // outfit body grid
            OutfitBodyGridView(outfit: outfit)
            
            Divider()
            
            // bottom: two buttons
            HStack(spacing: 0) {
                Button {
                    onShowAnother()
                } label: {
                    Text("Show another")
                        .font(.custom("DMSans-Medium", size: 13))
                        .foregroundStyle(Color.themeTextSoft)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 13)
                }

                Divider()
                    .frame(height: 44)
                
                Button {
                    onWearIt(outfit)
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "checkmark")
                            .font(.system(size: 12, weight: .semibold))
                        Text("Wear It")
                            .font(.custom("DMSans-Semibold", size: 13))
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 13)
                    .background(Color.themeAccent)
                }
            }
        }
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .strokeBorder(Color.themeBorder, lineWidth: 1.5)
         )
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
    }
    
    // MARK: - Confirmed Card
    /// user logged an outfit today
    private func confirmedCard(outfit: Outfit) -> some View {
        VStack(spacing: 0) {
            
            // header: today's outfit
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 2) {
                    Label("Today's Outfit", systemImage: "checkmark.circle.fill")
                        .font(.custom("DMSans-SemiBold", size: 10))
                        .foregroundStyle(Color.themeGreen)
                        .textCase(.uppercase)
                        .tracking(0.8)
                    Text(outfit.name)
                        .font(.custom("DMSans-SemiBold", size: 16))
                        .foregroundStyle(Color.themeText)
                }
                Spacer()
                Button("Change") {
                    onChangeTapped()
                }
                .font(.custom("DMSans-Medium", size: 13))
                .foregroundStyle(Color.themeTextSoft)
            }
            .padding(16)

            Divider()

            // outfit body grid
            OutfitBodyGridView(outfit: outfit)
        }
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .strokeBorder(Color.themeBorder, lineWidth: 1.5)
        )
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
    }

    // MARK: - No Outfits Card
    private var noOutfitsCard: some View {
        VStack(spacing: 10) {
            Image(systemName: "tshirt")
                .font(.system(size: 28))
                .foregroundStyle(Color.themeAccentMid)
            Text("What are you wearing today?")
                .font(.custom("DMSans-SemiBold", size: 14))
                .foregroundStyle(Color.themeText)
            Text("Add some outfits first, then I'll suggest what to wear.")
                .font(.custom("DMSans-Regular", size: 12))
                .foregroundStyle(Color.themeTextSoft)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 28)
        .padding(.horizontal, 20)
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .strokeBorder(Color.themeBorder.opacity(0.6), lineWidth: 1.5, antialiased: true)
        )
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
    }
}
    
