//
//  OutfitFinalizeView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 26.01.2026.
//

import SwiftUI
import SwiftData

struct OutfitFinalizeView: View {
    var viewModel: AddOutfitViewModel?
    var existingOutfit: Outfit?
    
    var onDelete: (() -> Void)? = nil
    
    @Binding var isPresented: Bool
    @Environment(\.modelContext) private var modelContext
    @State private var showDeleteAlert = false
    
    private var isEditing: Bool { existingOutfit != nil }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                // MARK: - Outfit Preview Card
                VStack(spacing: 12) {
                    Text(isEditing ? "Edit Outfit" : "Outfit Preview")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundStyle(Color.themeTextSoft)
                        .frame(maxWidth: .infinity, alignment: .center)
                    
                    if let outfit = existingOutfit {
                        OutfitCard(outfit: outfit, showName: false, isCompact: false)
                    } else if let snapshot = viewModel?.canvasSnapshot {
                        Image(uiImage: snapshot)
                            .resizable()
                            .scaledToFit()
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    } else if let vm = viewModel {
                        OutfitCard(
                            items: Array(vm.selectedItems),
                            name: "",
                            showName: false,
                            isCompact: false
                        )
                    }
                }
                .padding(16)
                .background(Color.themeSurface)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .shadow(color: Color.themeText.opacity(0.06), radius: 8, x: 0, y: 2)

                // MARK: - Outfit Details
                VStack(alignment: .leading, spacing: 0) {
                    Text("OUTFIT DETAILS")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundStyle(Color.themeTextSoft)
                        .padding(.horizontal, 4)
                        .padding(.bottom, 8)

                    VStack(spacing: 0) {
                        // Name
                        HStack(spacing: 12) {
                            Image(systemName: "pencil")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundStyle(Color.themeTextMid)
                                .frame(width: 20)
                            TextField("Name (e.g. Summer Date)", text: nameBinding)
                                .font(.subheadline)
                                .foregroundStyle(Color.themeText)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 14)

                        Divider().padding(.leading, 48)

                        // Season
                        HStack(spacing: 12) {
                            Image(systemName: "cloud.sun")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundStyle(Color.themeTextMid)
                                .frame(width: 20)
                            Text("Season")
                                .font(.subheadline)
                                .foregroundStyle(Color.themeText)
                                .fixedSize()
                            Spacer(minLength: 8)
                            Picker("", selection: seasonBinding) {
                                Label("All Seasons", systemImage: "globe").tag(Season?.none)
                                ForEach(Season.allCases, id: \.self) { season in
                                    Label(season.rawValue, systemImage: season.icon)
                                        .tag(Season?.some(season))
                                }
                            }
                            .pickerStyle(.menu)
                            .tint(Color.themeAccent)
                            .fixedSize()
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)

                        Divider().padding(.leading, 48)

                        // Occasion
                        HStack(spacing: 12) {
                            Image(systemName: "star.circle")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundStyle(Color.themeTextMid)
                                .frame(width: 20)
                            Text("Occasion")
                                .font(.subheadline)
                                .foregroundStyle(Color.themeText)
                                .fixedSize()
                            Spacer(minLength: 8)
                            Picker("", selection: occasionBinding) {
                                Label("All Occasions", systemImage: "star.square").tag(Occasion?.none)
                                ForEach(Occasion.allCases, id: \.self) { occasion in
                                    Label(occasion.rawValue, systemImage: occasion.icon)
                                        .tag(Occasion?.some(occasion))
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
                    if let vm = viewModel, !isEditing {
                        vm.saveOutfit(context: modelContext)
                    }
                    isPresented = false
                } label: {
                    Text(isEditing ? "Done" : "Save Outfit")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(nameBinding.wrappedValue.isEmpty ? Color.themeTextSoft : Color.themeAccent)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        .shadow(color: Color.themeAccent.opacity(nameBinding.wrappedValue.isEmpty ? 0 : 0.3), radius: 6, y: 3)
                }
                .disabled(nameBinding.wrappedValue.isEmpty)

                // MARK: - Delete Button (edit mode)
                if isEditing {
                    Button {
                        showDeleteAlert = true
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "trash")
                            Text("Delete Outfit")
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
        .navigationTitle(isEditing ? "Edit Outfit" : "Finish Outfit")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Delete Outfit?", isPresented: $showDeleteAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Delete", role: .destructive) {
                if let outfit = existingOutfit {
                    // 1. Delete the object
                    modelContext.delete(outfit)
                    
                    // 2. Close the sheet
                    isPresented = false
                    
                    // 3. Tell the DetailView to pop
                    onDelete?()
                }
            }
        } message: {
            Text("Are you sure you want to delete this outfit? This action cannot be undone.")
        }
    }
    
    // MARK: - Custom Bindings
    private var nameBinding: Binding<String> {
        if let outfit = existingOutfit {
            return Bindable(outfit).name
        } else {
            return Binding(
                get: { viewModel?.name ?? "" },
                set: { viewModel?.name = $0 }
            )
        }
    }
    
    private var seasonBinding: Binding<Season?> {
        if let outfit = existingOutfit {
            return Bindable(outfit).season
        } else {
            return Binding(
                get: { viewModel?.season },
                set: { viewModel?.season = $0 }
            )
        }
    }
    
    private var occasionBinding: Binding<Occasion?> {
        if let outfit = existingOutfit {
            return Bindable(outfit).occasion
        } else {
            return Binding(
                get: { viewModel?.occasion },
                set: { viewModel?.occasion = $0 }
            )
        }
    }
}
