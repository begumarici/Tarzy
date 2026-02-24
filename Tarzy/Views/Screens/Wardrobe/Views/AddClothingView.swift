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

    init(item: ClothingItem? = nil) {
        _viewModel = State(initialValue: AddClothingViewModel(item: item))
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
                        Text("None").tag(Season?.none)
                        ForEach(Season.allCases, id: \.self) { season in
                            Label(season.rawValue, systemImage: season.icon).tag(Season?.some(season))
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
        }
    }

    // MARK: - Image Preview
    @ViewBuilder
    private var imagePreview: some View {
        if let image = viewModel.selectedImage {
            Image(uiImage: image)
                .resizable()
                .scaledToFit()
                .frame(height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 12))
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
