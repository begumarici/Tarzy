//
//  OutfitDetailView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 26.01.2026.
//

import SwiftUI
import SwiftData

struct OutfitDetailView: View {
    @Bindable var outfit: Outfit
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = OutfitDetailViewModel()

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {

                // MARK: - Hero Card
                OutfitCard(outfit: outfit, showName: false, isCompact: false)
                    .padding(.horizontal)
                    .shadow(color: .black.opacity(0.08), radius: 12, y: 6)

                // MARK: - Name & Tags
                VStack(spacing: 14) {
                    Text(outfit.name)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundStyle(Color.themeText)
                        .multilineTextAlignment(.center)

                    HStack(spacing: 8) {
                        if let season = outfit.season {
                            DetailChip(icon: season.icon, title: season.rawValue, color: season.color)
                        } else {
                            DetailChip(icon: "globe", title: "All Seasons", color: Color.themeTextSoft)
                        }

                        if let occasion = outfit.occasion {
                            DetailChip(icon: occasion.icon, title: occasion.rawValue, color: occasion.color)
                        } else {
                            DetailChip(icon: "star", title: "Any Occasion", color: Color.themeTextSoft)
                        }

                        DetailChip(
                            icon: "arrow.trianglehead.2.clockwise",
                            title: "\(outfit.wearCount)",
                            color: Color.themeTextSoft
                        )
                    }
                }

                // MARK: - Wear / Edit Buttons
                HStack(spacing: 10) {
                    if outfit.isWornToday {
                        Button {
                            withAnimation { viewModel.undoTodaysWear(outfit: outfit, context: modelContext) }
                        } label: {
                            HStack(spacing: 8) {
                                Image(systemName: "arrow.uturn.backward.circle")
                                Text("Undo Wear")
                            }
                            .font(.headline)
                            .foregroundStyle(Color.themeWarn)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color.themeWarnSoft)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                    } else {
                        Button {
                            withAnimation { viewModel.logWear(outfit: outfit, context: modelContext) }
                        } label: {
                            HStack(spacing: 8) {
                                Image(systemName: "calendar.badge.plus")
                                Text("Log Wear Today")
                            }
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color.themeAccent)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                            .shadow(color: Color.themeAccent.opacity(0.3), radius: 6, y: 3)
                        }
                    }

                    Button {
                        viewModel.showEditSheet = true
                    } label: {
                        Image(systemName: "pencil")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(Color.themeAccent)
                            .frame(width: 50, height: 50)
                            .background(Color.themeAccentSoft)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                }
                .padding(.horizontal)

                Divider().padding(.horizontal)

                // MARK: - Items List
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Items in this Look")
                            .font(.headline)
                            .foregroundStyle(Color.themeText)
                        Spacer()
                        if !outfit.clothingItems.isEmpty {
                            Text("\(outfit.clothingItems.count)")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundStyle(Color.themeAccent)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 4)
                                .background(Color.themeAccentSoft)
                                .clipShape(Capsule())
                        }
                    }
                    .padding(.horizontal)

                    if outfit.clothingItems.isEmpty {
                        HStack(spacing: 12) {
                            Image(systemName: "tshirt")
                                .font(.title2)
                                .foregroundStyle(Color.themeTextSoft)
                            VStack(alignment: .leading, spacing: 2) {
                                Text("No items in this outfit")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .foregroundStyle(Color.themeText)
                                Text("The items may have been deleted.")
                                    .font(.caption)
                                    .foregroundStyle(Color.themeTextSoft)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(Color.themeSurface)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        .shadow(color: Color.themeText.opacity(0.05), radius: 6, y: 2)
                        .padding(.horizontal)
                        .padding(.bottom, 12)
                    } else {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 14) {
                                ForEach(outfit.clothingItems) { item in
                                    NavigationLink {
                                        ClothingDetailView(item: item)
                                    } label: {
                                        VStack(spacing: 6) {
                                            if let image = viewModel.itemImage(for: item) {
                                                Image(uiImage: image)
                                                    .resizable()
                                                    .scaledToFill()
                                                    .frame(width: 90, height: 90)
                                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                                    .shadow(color: Color.themeText.opacity(0.07), radius: 4, y: 2)
                                            }
                                            Text(item.name)
                                                .font(.caption)
                                                .fontWeight(.medium)
                                                .lineLimit(1)
                                                .frame(width: 90)
                                                .foregroundStyle(Color.themeTextMid)
                                        }
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .padding(.horizontal)
                            .padding(.bottom, 20)
                        }
                    }
                }
            }
            .padding(.vertical)
        }
        .background(Color.themeBg)
        .navigationTitle("Outfit Detail")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $viewModel.showEditSheet) {
            NavigationStack {
                OutfitFinalizeView(
                    viewModel: nil,
                    existingOutfit: outfit,
                    onDelete: { dismiss() },
                    isPresented: $viewModel.showEditSheet
                )
            }
        }
    }
}
