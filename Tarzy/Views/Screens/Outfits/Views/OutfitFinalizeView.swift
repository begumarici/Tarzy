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
        Form {
            // MARK: - Visual Preview
            Section {
                VStack(spacing: 16) {
                    Text(isEditing ? "Edit Outfit Details" : "Outfit Preview")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .center)
                    
                    if let outfit = existingOutfit {
                        OutfitCard(outfit: outfit, showName: false, isCompact: false)
                    } else if let vm = viewModel {
                        OutfitCard(
                            items: Array(vm.selectedItems),
                            name: "",
                            showName: false,
                            isCompact: false
                        )
                    }
                }
                .padding(.vertical)
                .listRowBackground(Color.clear)
            }
            
            // MARK: - Outfit Details
            Section("Outfit Details") {
                TextField("Name (e.g. Summer Date)", text: nameBinding)
                
                Picker("Season", selection: seasonBinding) {
                    Label("All Seasons", systemImage: "globe").tag(Season?.none)
                    ForEach(Season.allCases, id: \.self) { season in
                        Label(season.rawValue, systemImage: season.icon)
                            .tag(Season?.some(season))
                    }
                }
                
                Picker("Occasion", selection: occasionBinding) {
                    Label("All Occasions", systemImage: "star.square").tag(Occasion?.none)
                    ForEach(Occasion.allCases, id: \.self) { occasion in
                        Label(occasion.rawValue, systemImage: occasion.icon)
                            .tag(Occasion?.some(occasion))
                    }
                }
            }
            
            // MARK: - Delete Button (edit mode)
            if isEditing {
                Section {
                    Button(role: .destructive) {
                        showDeleteAlert = true
                    } label: {
                        Text("Delete Outfit")
                            .frame(maxWidth: .infinity, alignment: .center)
                    }
                }
            }
        }
        .navigationTitle(isEditing ? "Edit Outfit" : "Finish Outfit")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button(isEditing ? "Done" : "Save") {
                    if let vm = viewModel, !isEditing {
                        vm.saveOutfit(context: modelContext)
                    }
                    isPresented = false
                }
                .disabled(nameBinding.wrappedValue.isEmpty)
                .fontWeight(.bold)
            }
        }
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
