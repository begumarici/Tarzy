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
                VStack(alignment: .leading, spacing: 4) {
                    Label("Suggested for today", systemImage: "sparkles")
                        .font(.custom("DMSans-SemiBold", size: 11))
                        .foregroundStyle(Color.themeAccent)
                        .textCase(.uppercase)
                        .tracking(0.6)
                    Text(outfit.name)
                        .font(.custom("DMSans-Bold", size: 17))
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
                        .foregroundStyle(Color.themeTextMid)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                }

                Divider()
                    .frame(height: 44)
                
                Button {
                    onWearIt(outfit)
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "checkmark")
                            .font(.system(size: 12, weight: .bold))
                        Text("Wear It")
                            .font(.custom("DMSans-Bold", size: 13))
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.themeAccent)
                }
            }
        }
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: Color.themeText.opacity(0.1), radius: 12, x: 0, y: 4)
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
    }
    
    // MARK: - Confirmed Card
    /// user logged an outfit today
    private func confirmedCard(outfit: Outfit) -> some View {
        VStack(spacing: 0) {
            
            // header: today's outfit
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Label("Today's Outfit", systemImage: "checkmark.circle.fill")
                        .font(.custom("DMSans-SemiBold", size: 11))
                        .foregroundStyle(Color.themeGreen)
                        .textCase(.uppercase)
                        .tracking(0.6)
                    Text(outfit.name)
                        .font(.custom("DMSans-Bold", size: 17))
                        .foregroundStyle(Color.themeText)
                }
                Spacer()
                Button("Change") {
                    onChangeTapped()
                }
                .font(.custom("DMSans-Medium", size: 13))
                .foregroundStyle(Color.themeTextMid)
            }
            .padding(16)

            Divider()

            // outfit body grid
            OutfitBodyGridView(outfit: outfit)
        }
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: Color.themeText.opacity(0.1), radius: 12, x: 0, y: 4)
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
    }

    // MARK: - No Outfits Card
    private var noOutfitsCard: some View {
        VStack(spacing: 12) {
            Image(systemName: "tshirt")
                .font(.system(size: 32))
                .foregroundStyle(Color.themeAccentMid)
            Text("What are you wearing today?")
                .font(.custom("DMSans-Bold", size: 15))
                .foregroundStyle(Color.themeText)
            Text("Add some outfits first, then I'll suggest what to wear.")
                .font(.custom("DMSans-Regular", size: 13))
                .foregroundStyle(Color.themeTextSoft)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 32)
        .padding(.horizontal, 20)
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: Color.themeText.opacity(0.08), radius: 10, x: 0, y: 3)
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
    }
}
    
