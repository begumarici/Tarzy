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
            ScrollView {
                VStack(spacing: 20) {

                    // MARK: - Photo Section
                    VStack(spacing: 14) {
                        imagePreview

                        HStack(spacing: 10) {
                            // Gallery button
                            PhotosPicker(selection: $viewModel.selectedPhoto, matching: .images) {
                                Label("Gallery", systemImage: "photo.on.rectangle")
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                    .foregroundStyle(Color.themeAccent)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background(Color.themeAccentSoft)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                            }
                            .disabled(viewModel.isProcessingImage)

                            // Camera button
                            Button {
                                viewModel.showingCamera = true
                            } label: {
                                Label("Camera", systemImage: "camera")
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                    .foregroundStyle(Color.themeAccent)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background(Color.themeAccentSoft)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                            }
                            .disabled(viewModel.isProcessingImage)
                        }
                    }
                    .padding(16)
                    .background(Color.themeSurface)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .shadow(color: Color.themeText.opacity(0.06), radius: 8, x: 0, y: 2)

                    // MARK: - Item Details
                    VStack(alignment: .leading, spacing: 0) {
                        Text("ITEM DETAILS")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundStyle(Color.themeTextSoft)
                            .padding(.horizontal, 4)
                            .padding(.bottom, 8)

                        VStack(spacing: 0) {
                            // Name field
                            HStack(spacing: 12) {
                                Image(systemName: "pencil")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundStyle(Color.themeTextMid)
                                    .frame(width: 20)
                                TextField("Name", text: $viewModel.name)
                                    .font(.subheadline)
                                    .foregroundStyle(Color.themeText)
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 14)

                            Divider().padding(.leading, 48)

                            // Category picker
                            HStack(spacing: 12) {
                                Image(systemName: "tag.fill")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundStyle(Color.themeTextMid)
                                    .frame(width: 20)
                                Text("Category")
                                    .font(.subheadline)
                                    .foregroundStyle(Color.themeText)
                                    .fixedSize()
                                Spacer(minLength: 8)
                                Picker("", selection: $viewModel.category) {
                                    ForEach(ClothingCategory.allCases, id: \.self) { category in
                                        Text(category.rawValue).tag(category)
                                    }
                                }
                                .pickerStyle(.menu)
                                .tint(Color.themeAccent)
                                .fixedSize()
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)

                            Divider().padding(.leading, 48)

                            // Season picker
                            HStack(spacing: 12) {
                                Image(systemName: "calendar")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundStyle(Color.themeTextMid)
                                    .frame(width: 20)
                                Text("Season")
                                    .font(.subheadline)
                                    .foregroundStyle(Color.themeText)
                                    .fixedSize()
                                Spacer(minLength: 8)
                                Picker("", selection: $viewModel.season) {
                                    Label("All Seasons", systemImage: "globe").tag(Season?.none)
                                    ForEach(Season.allCases, id: \.self) { season in
                                        Label(season.rawValue, systemImage: season.icon).tag(Season?.some(season))
                                    }
                                }
                                .pickerStyle(.menu)
                                .tint(Color.themeAccent)
                                .fixedSize()
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                        }
                        .background(Color.themeSurface)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .shadow(color: Color.themeText.opacity(0.06), radius: 8, x: 0, y: 2)
                    }

                    // MARK: - Save Button
                    Button {
                        viewModel.saveItem(context: modelContext, dismiss: dismiss)
                    } label: {
                        Text(viewModel.isEditMode ? "Save Changes" : "Add to Wardrobe")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(viewModel.canSave ? Color.themeAccent : Color.themeTextSoft)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                            .shadow(color: Color.themeAccent.opacity(viewModel.canSave ? 0.3 : 0), radius: 6, y: 3)
                    }
                    .disabled(!viewModel.canSave)

                    // MARK: - Delete Button (edit mode)
                    if viewModel.isEditMode {
                        Button {
                            viewModel.showingDeleteAlert = true
                        } label: {
                            HStack(spacing: 8) {
                                Image(systemName: "trash")
                                Text("Delete Item")
                            }
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundStyle(Color.themeWarn)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color.themeWarnSoft)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 16)
            }
            .background(Color.themeBg)
            .navigationTitle(viewModel.navigationTitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                        .foregroundStyle(Color.themeTextMid)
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
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.themeSurface2)
                .frame(height: 220)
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
                    .frame(height: 220)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 220)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
            }
        } else if viewModel.isEditMode,
                  let item = viewModel.itemToEdit,
                  let existingImage = ImageService.shared.loadImage(filename: item.imagePath) {
            Image(uiImage: existingImage)
                .resizable()
                .scaledToFit()
                .frame(height: 220)
                .clipShape(RoundedRectangle(cornerRadius: 14))
        } else {
            placeholderImage
        }
    }

    private var placeholderImage: some View {
        RoundedRectangle(cornerRadius: 14)
            .fill(Color.themeSurface2)
            .frame(height: 220)
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .strokeBorder(Color.themeBorder, style: StrokeStyle(lineWidth: 1.5, dash: [6]))
            )
            .overlay {
                VStack(spacing: 10) {
                    Image(systemName: "camera.fill")
                        .font(.system(size: 32))
                        .foregroundStyle(Color.themeAccentMid)
                    Text("Add a photo")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundStyle(Color.themeTextMid)
                    Text("Gallery or Camera")
                        .font(.caption)
                        .foregroundStyle(Color.themeTextSoft)
                }
            }
    }
}
