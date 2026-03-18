//
//  OnboardingChecklistView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 15.03.2026.
//

import SwiftUI

struct OnboardingChecklistView: View {

    let clothingItems: [ClothingItem]
    let outfits: [Outfit]
    let onAddClothing: () -> Void
    let onCreateOutfit: () -> Void

    // MARK: - Step State
    /// calculates whether each step has been completed
    
    private var hasTop: Bool {
        clothingItems.contains { $0.category == .top || $0.category == .dress }
    }

    private var hasBottom: Bool {
        clothingItems.contains { $0.category == .bottom || $0.category == .dress }
    }

    private var hasOutfit: Bool {
        !outfits.isEmpty
    }

    private var hasLoggedToday: Bool {
        outfits.contains { $0.isWornToday }
    }

    var body: some View {
        VStack(spacing: 0) {
            checklistCard
            emptyTodayCard
            quickActionsRow
        }
    }

    // MARK: - Checklist Card
    private var checklistCard: some View {
        VStack(alignment: .leading, spacing: 0) {

            // header
            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 6) {
                    Image(systemName: "hand.wave.fill")
                        .font(.custom("DMSans-SemiBold", size: 16))
                        .foregroundStyle(Color.themeAccent)
                    Text("Welcome to Tarzy")
                        .font(.custom("DMSans-SemiBold", size: 16))
                        .foregroundStyle(Color.themeText)
                }
                Text("Let's build your first outfit")
                    .font(.custom("DMSans-Regular", size: 12))
                    .foregroundStyle(Color.themeTextSoft)
            }
            .padding(.horizontal, 18)
            .padding(.top, 16)
            .padding(.bottom, 14)

            Divider()

            // Step 1: Add Top
            StepRowView(
                number: 1,
                title: "Add a top",
                subtitle: "T-shirt, shirt, dress...",
                isDone: hasTop,
                isActive: !hasTop
            ) { onAddClothing() }

            Divider().padding(.horizontal, 18)

            // Step 2: Add bottom
            StepRowView(
                number: 2,
                title: "Add a bottom",
                subtitle: "Jeans, trousers, skirt...",
                isDone: hasBottom,
                isActive: hasTop && !hasBottom
            ) { onAddClothing() }

            Divider().padding(.horizontal, 18)

            // Step 3: Create outfit
            StepRowView(
                number: 3,
                title: "Create your first outfit",
                subtitle: "Combine your pieces",
                isDone: hasOutfit,
                isActive: hasTop && hasBottom && !hasOutfit
            ) { onCreateOutfit() }

            Divider().padding(.horizontal, 18)

            // Step 4: Log today
            StepRowView(
                number: 4,
                title: "Log today's look",
                subtitle: "Start tracking what you wear",
                isDone: hasLoggedToday,
                isActive: hasOutfit && !hasLoggedToday
            ) { }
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

    // MARK: - Empty Today Card
    private var emptyTodayCard: some View {
        VStack(spacing: 10) {
            Image(systemName: "tshirt")
                .font(.system(size: 28))
                .foregroundStyle(Color.themeAccentMid)

            Text("What are you wearing today?")
                .font(.custom("DMSans-SemiBold", size: 14))
                .foregroundStyle(Color.themeText)

            Text("Add some outfits first,\nthen I'll suggest what to wear")
                .font(.custom("DMSans-Regular", size: 12))
                .foregroundStyle(Color.themeTextSoft)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 28)
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .strokeBorder(style: StrokeStyle(lineWidth: 1.5, dash: [6]))
                .foregroundStyle(Color.themeBorder)
        )
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
    }

    // MARK: - Quick Actions
    private var quickActionsRow: some View {
        HStack(spacing: 10) {
            QuickActionButton(icon: "hanger", label: "Add Clothing") {
                onAddClothing()
            }
            QuickActionButton(icon: "tshirt", label: "Create Outfit") {
                onCreateOutfit()
            }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
    }
}

// MARK: - StepRowView
private struct StepRowView: View {

    let number: Int
    let title: String
    let subtitle: String
    let isDone: Bool
    let isActive: Bool
    let onTap: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            
            // left side: number inside circle or checkmark
            ZStack {
                Circle()
                    .fill(circleFill)
                    .frame(width: 26, height: 26)

                if isDone {
                    Image(systemName: "checkmark")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundStyle(.white)
                } else {
                    Text("\(number)")
                        .font(.custom("DMSans-SemiBold", size: 11))
                        .foregroundStyle(numberColor)
                }
            }

            // body: title and subtitle
            VStack(alignment: .leading, spacing: 1) {
                Text(title)
                    .font(.custom("DMSans-SemiBold", size: 13))
                    .foregroundStyle(isDone ? Color.themeTextSoft : Color.themeText)
                    .strikethrough(isDone, color: Color.themeTextSoft)

                Text(subtitle)
                    .font(.custom("DMSans-Regular", size: 11))
                    .foregroundStyle(Color.themeTextSoft)
            }

            Spacer()

            // right side: show icon only if active
            if isActive {
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(Color.themeAccentMid)
            }
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 12)
        .contentShape(Rectangle()) // all row can be tapped
        .onTapGesture {
            guard isActive else { return }
            onTap()
        }
        .opacity(isDone || isActive ? 1 : 0.4)
    }

    private var circleFill: Color {
        if isDone { return Color.themeGreen }
        if isActive { return Color.themeAccent }
        return Color.themeSurface2
    }

    private var numberColor: Color {
        isActive ? .white : Color.themeTextSoft
    }
}
