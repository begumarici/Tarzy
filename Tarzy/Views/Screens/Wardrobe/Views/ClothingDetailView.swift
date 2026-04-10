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
                            .fill(Color.themeSurface2)
                            .frame(height: 300)
                            .overlay {
                                Image(systemName: "photo")
                                    .font(.system(size: 64))
                                    .foregroundStyle(Color.themeAccentMid)
                            }
                    }
                }
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .padding(.horizontal)
                .shadow(color: .black.opacity(0.08), radius: 12, y: 6)

                // MARK: - Name & Tags
                VStack(spacing: 14) {
                    Text(viewModel.item.name)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundStyle(Color.themeText)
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
                        DetailChip(
                            icon: "arrow.trianglehead.2.clockwise",
                            title: "\(viewModel.item.totalWearCount)",
                            color: Color.themeTextSoft
                        )
                    }
                }

                // MARK: - Edit Button
                Button {
                    viewModel.showingEditSheet = true
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "pencil")
                        Text("Edit Item")
                    }
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.themeAccent)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                    .shadow(color: Color.themeAccent.opacity(0.28), radius: 6, y: 3)
                }
                .padding(.horizontal)

                Divider().padding(.horizontal)

                // MARK: - Outfits with this Item
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Outfits with this Item")
                            .font(.headline)
                            .foregroundStyle(Color.themeText)
                        Spacer()
                        if !viewModel.item.outfits.isEmpty {
                            Text("\(viewModel.item.outfits.count)")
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

                    if viewModel.item.outfits.isEmpty {
                        HStack(spacing: 12) {
                            Image(systemName: "rectangle.stack")
                                .font(.title2)
                                .foregroundStyle(Color.themeAccentMid)
                            VStack(alignment: .leading, spacing: 2) {
                                Text("No outfits yet")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .foregroundStyle(Color.themeText)
                                Text("This item hasn't been added to any outfit.")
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
                                ForEach(viewModel.item.outfits) { outfit in
                                    NavigationLink {
                                        OutfitDetailView(outfit: outfit)
                                    } label: {
                                        VStack(spacing: 6) {
                                            OutfitCard(outfit: outfit, showName: false, isCompact: true)
                                                .frame(width: 110, height: 140)
                                                .clipped()
                                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                                .shadow(color: Color.themeText.opacity(0.07), radius: 6, y: 2)
                                            Text(outfit.name)
                                                .font(.caption)
                                                .fontWeight(.medium)
                                                .lineLimit(1)
                                                .frame(width: 110)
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
        .navigationTitle("Item Detail")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $viewModel.showingEditSheet) {
            AddClothingView(item: viewModel.item, onDelete: {
                dismiss()
            })
        }
    }
}
