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
            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 8) {
                    Image(systemName: "hand.wave.fill")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(Color.themeAccent)
                    Text("Welcome to Tarzy")
                        .font(.custom("DMSans-Bold", size: 17))
                        .foregroundStyle(Color.themeText)
                }
                Text("Let's build your first outfit")
                    .font(.custom("DMSans-Regular", size: 13))
                    .foregroundStyle(Color.themeTextSoft)
            }
            .padding(.horizontal, 18)
            .padding(.top, 18)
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
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: Color.themeText.opacity(0.09), radius: 12, x: 0, y: 4)
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
    }

    // MARK: - Empty Today Card
    private var emptyTodayCard: some View {
        VStack(spacing: 12) {
            Image(systemName: "tshirt")
                .font(.system(size: 32))
                .foregroundStyle(Color.themeAccentMid)

            Text("What are you wearing today?")
                .font(.custom("DMSans-Bold", size: 15))
                .foregroundStyle(Color.themeText)

            Text("Add some outfits first,\nthen I'll suggest what to wear")
                .font(.custom("DMSans-Regular", size: 13))
                .foregroundStyle(Color.themeTextSoft)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 32)
        .background(Color.themeSurface)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: Color.themeText.opacity(0.07), radius: 8, x: 0, y: 2)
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
        HStack(spacing: 14) {

            // left side: number inside circle or checkmark
            ZStack {
                Circle()
                    .fill(circleFill)
                    .frame(width: 28, height: 28)

                if isDone {
                    Image(systemName: "checkmark")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(.white)
                } else {
                    Text("\(number)")
                        .font(.custom("DMSans-Bold", size: 12))
                        .foregroundStyle(numberColor)
                }
            }

            // body: title and subtitle
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.custom("DMSans-SemiBold", size: 14))
                    .foregroundStyle(isDone ? Color.themeTextSoft : Color.themeText)
                    .strikethrough(isDone, color: Color.themeTextSoft)

                Text(subtitle)
                    .font(.custom("DMSans-Regular", size: 12))
                    .foregroundStyle(Color.themeTextSoft)
            }

            Spacer()

            // right side: show icon only if active
            if isActive {
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(Color.themeAccent)
            }
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 14)
        .contentShape(Rectangle())
        .onTapGesture {
            guard isActive else { return }
            onTap()
        }
        .opacity(isDone || isActive ? 1 : 0.35)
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
