//
//  ClothingDetailView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 25.01.2026.
//

import SwiftUI
import SwiftData

struct ClothingDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: ClothingDetailViewModel

    init(item: ClothingItem) {
        _viewModel = State(initialValue: ClothingDetailViewModel(item: item))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {

                // MARK: - Hero Image Card
                Group {
                    if let image = viewModel.itemImage {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: .infinity)
                            .frame(height: 300)
                            .clipped()
                    } else {
                        Rectangle()
                            .fill(Color(.systemGray5))
                            .frame(height: 300)
                            .overlay {
                                Image(systemName: "photo")
                                    .font(.system(size: 64))
                                    .foregroundStyle(.secondary)
                            }
                    }
                }
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding(.horizontal)
                .shadow(color: .black.opacity(0.08), radius: 10, y: 5)

                // MARK: - Name & Tags
                VStack(spacing: 16) {
                    Text(viewModel.item.name)
                        .font(.title2)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)

                    HStack(spacing: 8) {
                        DetailChip(
                            icon: nil,
                            title: viewModel.item.category.rawValue,
                            color: viewModel.item.category.color
                        )
                        if let season = viewModel.item.season {
                            DetailChip(
                                icon: season.icon,
                                title: season.rawValue,
                                color: season.color
                            )
                        }
                    }
                }

                Divider().padding(.horizontal)

                // MARK: - Stats
                HStack(spacing: 40) {
                    StatView(value: "\(viewModel.item.usageCount)", label: "Outfits")
                    Divider().frame(height: 35)
                    StatView(value: "\(viewModel.item.totalWearCount)", label: "Times Worn")
                }

                // MARK: - Outfits with this Item
                Divider().padding(.horizontal)

                VStack(alignment: .leading, spacing: 12) {
                    Text("Outfits with this Item")
                        .font(.headline)
                        .padding(.horizontal)
                        .padding(.top, 10)

                    if viewModel.item.outfits.isEmpty {
                        HStack(spacing: 12) {
                            Image(systemName: "rectangle.stack")
                                .font(.title2)
                                .foregroundStyle(.secondary)
                            VStack(alignment: .leading, spacing: 2) {
                                Text("No outfits yet")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .foregroundStyle(.primary)
                                Text("This item hasn't been added to any outfit.")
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
                                ForEach(viewModel.item.outfits) { outfit in
                                    NavigationLink {
                                        OutfitDetailView(outfit: outfit)
                                    } label: {
                                        VStack(spacing: 6) {
                                            OutfitCard(outfit: outfit, showName: false, isCompact: true)
                                                .frame(width: 110, height: 140)
                                                .clipped()
                                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                            Text(outfit.name)
                                                .font(.caption)
                                                .lineLimit(1)
                                                .frame(width: 110)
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
        .navigationTitle("Item Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Edit") { viewModel.showingEditSheet = true }
                    .fontWeight(.medium)
            }
        }
        .sheet(isPresented: $viewModel.showingEditSheet) {
            AddClothingView(item: viewModel.item, onDelete: {
                dismiss()
            })
        }
    }
}
