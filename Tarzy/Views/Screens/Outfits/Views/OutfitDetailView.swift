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
                    .shadow(color: .black.opacity(0.08), radius: 10, y: 5)

                // MARK: - Name & Tags
                VStack(spacing: 16) {
                    Text(outfit.name)
                        .font(.title2)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)

                    HStack(spacing: 12) {
                        if let season = outfit.season {
                            DetailChip(icon: season.icon, title: season.rawValue, color: season.color)
                        } else {
                            DetailChip(icon: "globe", title: "All Seasons", color: .gray)
                        }

                        if let occasion = outfit.occasion {
                            DetailChip(icon: occasion.icon, title: occasion.rawValue, color: .blue)
                        } else {
                            DetailChip(icon: "star", title: "Any Occasion", color: .gray)
                        }
                    }
                }

                Divider().padding(.horizontal)

                // MARK: - Stats & Button
                VStack(spacing: 20) {
                    HStack(spacing: 40) {
                        StatView(value: "\(outfit.wearCount)", label: "Times Worn")
                        Divider().frame(height: 35)
                        StatView(
                            value: outfit.lastWornDate?.formatted(date: .abbreviated, time: .omitted) ?? "Never",
                            label: "Last Worn"
                        )
                    }

                    if outfit.isWornToday {
                        Button {
                            withAnimation { viewModel.undoTodaysWear(outfit: outfit, context: modelContext) }
                        } label: {
                            HStack {
                                Image(systemName: "arrow.uturn.backward.circle")
                                Text("Worn Today · Undo")
                            }
                            .font(.headline)
                            .foregroundStyle(.orange)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange.opacity(0.1))
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                        .padding(.horizontal, 30)
                    } else {
                        Button {
                            withAnimation { viewModel.logWear(outfit: outfit, context: modelContext) }
                        } label: {
                            HStack {
                                Image(systemName: "calendar.badge.plus")
                                Text("Log Wear Today")
                            }
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                            .shadow(color: .blue.opacity(0.3), radius: 5, y: 3)
                        }
                        .padding(.horizontal, 30)
                    }
                }

                // MARK: - Items List
                VStack(alignment: .leading, spacing: 12) {
                    Text("Items in this Look")
                        .font(.headline)
                        .padding(.horizontal)
                        .padding(.top, 10)

                    if outfit.clothingItems.isEmpty {
                        HStack(spacing: 12) {
                            Image(systemName: "tshirt")
                                .font(.title2)
                                .foregroundStyle(.secondary)
                            VStack(alignment: .leading, spacing: 2) {
                                Text("No items in this outfit")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .foregroundStyle(.primary)
                                Text("The items may have been deleted.")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(Color(.systemGray6))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .padding(.horizontal)
                        .padding(.bottom, 12)
                    } else {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 15) {
                                ForEach(outfit.clothingItems) { item in
                                    NavigationLink {
                                        ClothingDetailView(item: item)
                                    } label: {
                                        VStack {
                                            if let image = viewModel.itemImage(for: item) {
                                                Image(uiImage: image)
                                                    .resizable()
                                                    .scaledToFill()
                                                    .frame(width: 90, height: 90)
                                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                                    .overlay(
                                                        RoundedRectangle(cornerRadius: 12)
                                                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                                                    )
                                            }
                                            Text(item.name)
                                                .font(.caption)
                                                .lineLimit(1)
                                                .frame(width: 90)
                                                .foregroundStyle(.primary)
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
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Edit") { viewModel.showEditSheet = true }
            }
        }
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

// MARK: - StatView
struct StatView: View {
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.title3)
                .fontWeight(.bold)
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
                .textCase(.uppercase)
        }
    }
}
