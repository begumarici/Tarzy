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
            VStack(spacing: 0) {
                itemImage

                VStack(alignment: .leading, spacing: 24) {
                    headerSection
                    Divider()
                    statsSection
                    Divider()

                    Button(role: .destructive) {
                        viewModel.showingDeleteAlert = true
                    } label: {
                        Label("Delete Item", systemImage: "trash")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .padding(.bottom, 8)
                }
                .padding(20)
            }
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
            AddClothingView(item: viewModel.item)
        }
        .alert("Delete Item?", isPresented: $viewModel.showingDeleteAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Delete", role: .destructive) {
                viewModel.deleteItem(context: modelContext, dismiss: dismiss)
            }
        } message: {
            Text("This action cannot be undone.")
        }
    }

    private var itemImage: some View {
        Group {
            if let image = viewModel.itemImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                    .frame(height: 320)
                    .clipped()
            } else {
                Rectangle()
                    .fill(Color(.systemGray5))
                    .frame(height: 320)
                    .overlay {
                        Image(systemName: "photo")
                            .font(.system(size: 64))
                            .foregroundStyle(.secondary)
                    }
            }
        }
    }

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(viewModel.item.name)
                .font(.title2)
                .fontWeight(.bold)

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
    }

    private var statsSection: some View {
        HStack(spacing: 0) {
            statItem(value: "\(viewModel.item.usageCount)", label: "Outfits", icon: "tshirt.fill")
            Divider().frame(height: 40)
            statItem(value: "\(viewModel.item.totalWearCount)", label: "Times Worn", icon: "repeat")
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private func statItem(value: String, label: String, icon: String) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
    }
}
