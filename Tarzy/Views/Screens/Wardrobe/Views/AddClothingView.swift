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

                        HStack(spacing: 12) {
                            // Gallery button
                            PhotosPicker(selection: $viewModel.selectedPhoto, matching: .images) {
                                Label {
                                    Text(viewModel.isEditMode ? "Change Photo" : "Gallery")
                                        .foregroundStyle(Color.themeText)
                                } icon: {
                                    Image(systemName: "photo.on.rectangle")
                                        .foregroundStyle(Color.themeAccent)
                                }
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                                .background(Color.themeSurface)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .strokeBorder(Color.themeBorder, lineWidth: 1)
                                )
                            }
                            .disabled(viewModel.isProcessingImage)

                            // Camera button
                            Button {
                                viewModel.showingCamera = true
                            } label: {
                                Label {
                                    Text("Camera")
                                        .foregroundStyle(Color.themeText)
                                } icon: {
                                    Image(systemName: "camera")
                                        .foregroundStyle(Color.themeAccent)
                                }
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                                .background(Color.themeSurface)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .strokeBorder(Color.themeBorder, lineWidth: 1)
                                )
                            }
                            .disabled(viewModel.isProcessingImage)
                        }
                    }
                }
                .listRowBackground(Color.themeSurface)
                .listRowSeparator(.hidden)

                Section("Item Details") {
                    TextField("Name", text: $viewModel.name)
                        .foregroundStyle(Color.themeText)

                    Picker(selection: $viewModel.category) {
                        ForEach(ClothingCategory.allCases, id: \.self) { category in
                            Text(category.rawValue).tag(category)
                        }
                    } label: {
                        HStack {
                            Image(systemName: "tag.fill")
                                .foregroundStyle(Color.themeTextMid)
                            Text("Category")
                        }
                    }
                    .tint(Color.themeAccent)

                    Picker(selection: $viewModel.season) {
                        Label("All Seasons", systemImage: "globe").tag(Season?.none)
                        ForEach(Season.allCases, id: \.self) { season in
                            Label(season.rawValue, systemImage: season.icon).tag(Season?.some(season))
                        }
                    } label: {
                        HStack {
                            Image(systemName: "calendar")
                                .foregroundStyle(Color.themeTextMid)
                            Text("Season")
                        }
                    }
                    .tint(Color.themeAccent)
                }
                .listRowBackground(Color.themeSurface)

                if viewModel.isEditMode {
                    Section {
                        Button(role: .destructive) {
                            viewModel.showingDeleteAlert = true
                        } label: {
                            Text("Delete Item")
                                .frame(maxWidth: .infinity, alignment: .center)
                        }
                        .foregroundStyle(Color.themeWarn)
                    }
                    .listRowBackground(Color.themeSurface)
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.themeBg)
            .navigationTitle(viewModel.navigationTitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                        .foregroundStyle(Color.themeTextMid)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        viewModel.saveItem(context: modelContext, dismiss: dismiss)
                    }
                    .disabled(!viewModel.canSave)
                    .foregroundStyle(viewModel.canSave ? Color.themeAccent : Color.themeTextSoft)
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
            .fullScreenCover(isPresented: $viewModel.showingCamera) {
                CameraPickerView { image in
                    Task { await viewModel.processImage(image) }
                }
                .ignoresSafeArea()
            }
        }
    }

    // MARK: - Image Preview
    @ViewBuilder
    private var imagePreview: some View {
        if viewModel.isProcessingImage {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.themeSurface2)
                .frame(height: 200)
                .overlay {
                    VStack(spacing: 12) {
                        ProgressView()
                            .scaleEffect(1.2)
                            .tint(Color.themeAccent)
                        Text("Removing background...")
                            .font(.subheadline)
                            .foregroundStyle(Color.themeTextMid)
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
            .fill(Color.themeSurface2)
            .frame(height: 200)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .strokeBorder(Color.themeBorder, style: StrokeStyle(lineWidth: 1, dash: [6]))
            )
            .overlay {
                VStack(spacing: 12) {
                    Image(systemName: "photo")
                        .font(.largeTitle)
                        .foregroundStyle(Color.themeTextSoft)
                    Text("Add Photo")
                        .font(.subheadline)
                        .foregroundStyle(Color.themeTextMid)
                }
            }
    }
}
