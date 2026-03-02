//
//  AddClothingView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 25.01.2026.
//

import SwiftUI
import PhotosUI
import SwiftData

struct AddClothingView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: AddClothingViewModel
    var onDelete: (() -> Void)? = nil

    init(item: ClothingItem? = nil, onDelete: (() -> Void)? = nil) {
        _viewModel = State(initialValue: AddClothingViewModel(item: item))
        self.onDelete = onDelete
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    VStack(spacing: 16) {
                        imagePreview

                        PhotosPicker(selection: $viewModel.selectedPhoto, matching: .images) {
                            Label(viewModel.isEditMode ? "Change Photo" : "Choose Photo",
                                  systemImage: "photo.on.rectangle")
                            .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.bordered)
                        .disabled(viewModel.isProcessingImage)
                    }
                }

                Section("Item Details") {
                    TextField("Name", text: $viewModel.name)

                    Picker("Category", selection: $viewModel.category) {
                        ForEach(ClothingCategory.allCases, id: \.self) { category in
                            Text(category.rawValue).tag(category)
                        }
                    }

                    Picker("Season", selection: $viewModel.season) {
                        Label("All Seasons", systemImage: "globe").tag(Season?.none)
                        ForEach(Season.allCases, id: \.self) { season in
                            Label(season.rawValue, systemImage: season.icon).tag(Season?.some(season))
                        }
                    }
                }

                if viewModel.isEditMode {
                    Section {
                        Button(role: .destructive) {
                            viewModel.showingDeleteAlert = true
                        } label: {
                            Text("Delete Item")
                                .frame(maxWidth: .infinity, alignment: .center)
                        }
                    }
                }
            }
            .navigationTitle(viewModel.navigationTitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        viewModel.saveItem(context: modelContext, dismiss: dismiss)
                    }
                    .disabled(!viewModel.canSave)
                    .fontWeight(.semibold)
                }
            }
            .onChange(of: viewModel.selectedPhoto) { _, newValue in
                Task { await viewModel.loadPhoto(from: newValue) }
            }
            .alert("Delete Item?", isPresented: $viewModel.showingDeleteAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    viewModel.deleteItem(context: modelContext)
                    dismiss()
                    onDelete?()
                }
            } message: {
                Text("This action cannot be undone.")
            }
        }
    }

    // MARK: - Image Preview
    @ViewBuilder
    private var imagePreview: some View {
        if viewModel.isProcessingImage {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray6))
                .frame(height: 200)
                .overlay {
                    VStack(spacing: 12) {
                        ProgressView()
                            .scaleEffect(1.2)
                        Text("Removing background...")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
        } else if let image = viewModel.selectedImage {
            ZStack {
                CheckerboardPattern()
                    .frame(height: 200)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        } else if viewModel.isEditMode,
                  let item = viewModel.itemToEdit,
                  let existingImage = ImageService.shared.loadImage(filename: item.imagePath) {
            Image(uiImage: existingImage)
                .resizable()
                .scaledToFit()
                .frame(height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 12))
        } else {
            placeholderImage
        }
    }

    private var placeholderImage: some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(Color(.systemGray6))
            .frame(height: 200)
            .overlay {
                VStack(spacing: 12) {
                    Image(systemName: "photo")
                        .font(.largeTitle)
                        .foregroundStyle(.secondary)
                    Text("Add Photo")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
    }
}

// MARK: - Checkerboard Pattern
struct CheckerboardPattern: View {
    var body: some View {
        Canvas { context, size in
            let tileSize: CGFloat = 10
            let cols = Int(size.width / tileSize) + 1
            let rows = Int(size.height / tileSize) + 1
            for row in 0..<rows {
                for col in 0..<cols {
                    let isLight = (row + col) % 2 == 0
                    let color: Color = isLight ? Color(.systemGray5) : Color(.systemGray4)
                    let rect = CGRect(x: CGFloat(col) * tileSize, y: CGFloat(row) * tileSize,
                                     width: tileSize, height: tileSize)
                    context.fill(Path(rect), with: .color(color))
                }
            }
        }
    }
}
