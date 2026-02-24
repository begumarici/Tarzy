//
//  OutfitSelectionView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 26.01.2026.
//

import SwiftUI
import SwiftData

struct OutfitSelectionView: View {
    @Bindable var viewModel: AddOutfitViewModel
    @Binding var isPresented: Bool
    @Query(sort: \ClothingItem.createdAt, order: .reverse) private var allItems: [ClothingItem]

    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        VStack(spacing: 0) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    FilterChip(title: "All", icon: "square.grid.2x2", isSelected: viewModel.selectedCategory == nil, color: .gray) {
                        withAnimation { viewModel.selectCategory(nil) }
                    }
                    ForEach(ClothingCategory.allCases, id: \.self) { category in
                        FilterChip(title: category.rawValue, isSelected: viewModel.selectedCategory == category, color: category.color) {
                            withAnimation { viewModel.selectCategory(category) }
                        }
                    }
                }
                .padding()
            }
            .background(Color(.systemBackground))

            Divider()

            ScrollView {
                let filteredItems = viewModel.filterItems(allItems)
                if filteredItems.isEmpty {
                    ContentUnavailableView("No Items Found", systemImage: "magnifyingglass", description: Text("Try a different search or category."))
                        .padding(.top, 40)
                } else {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(filteredItems) { item in
                            SelectableClothingCard(item: item, isSelected: viewModel.selectedItems.contains(item))
                                .onTapGesture {
                                    withAnimation(.snappy) { viewModel.toggleSelection(item) }
                                }
                        }
                    }
                    .padding()
                }
            }
            .background(Color(.systemGroupedBackground))
        }
        .navigationTitle("Select Clothes")
        .navigationBarTitleDisplayMode(.large)
        .searchable(text: $viewModel.searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search Wardrobe")
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { isPresented = false }
            }
            ToolbarItem(placement: .confirmationAction) {
                NavigationLink {
                    OutfitFinalizeView(viewModel: viewModel, existingOutfit: nil, isPresented: $isPresented)
                } label: {
                    Text("Next")
                }
                .disabled(viewModel.selectedItems.isEmpty)
            }
        }
    }
}
