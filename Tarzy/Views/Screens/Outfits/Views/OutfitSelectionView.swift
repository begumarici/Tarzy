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
            FilterScrollView(
                items: ClothingCategory.allCases,
                selectedItem: viewModel.selectedCategory,
                allTitle: "All",
                allIcon: "square.grid.2x2",
                onSelectAll: { withAnimation { viewModel.selectCategory(nil) } },
                itemTitle: { $0.rawValue },
                itemIcon: { _ in nil },
                itemColor: { $0.color },
                onSelectItem: { category in withAnimation { viewModel.selectCategory(category) } }
            )
            .background(Color.themeSurface)

            Divider()

            FilterScrollView(
                items: Season.allCases,
                selectedItem: viewModel.selectedSeason,
                allTitle: "All Seasons",
                allIcon: "globe",
                onSelectAll: { withAnimation { viewModel.selectSeason(nil) } },
                itemTitle: { $0.rawValue },
                itemIcon: { $0.icon },
                itemColor: { $0.color },
                onSelectItem: { season in withAnimation { viewModel.selectSeason(season) } }
            )
            .background(Color.themeSurface)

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
            .background(Color.themeBg)
        }
        .navigationTitle("Select Clothes")
        .navigationBarTitleDisplayMode(.large)
        .searchable(text: $viewModel.searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search Wardrobe")
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { isPresented = false }
                    .foregroundStyle(Color.themeTextMid)
            }
            ToolbarItem(placement: .confirmationAction) {
                NavigationLink {
                    OutfitFinalizeView(viewModel: viewModel, existingOutfit: nil, isPresented: $isPresented)
                } label: {
                    Text("Next")
                        .fontWeight(.semibold)
                        .foregroundStyle(viewModel.selectedItems.isEmpty ? Color.themeTextSoft : Color.themeAccent)
                }
                .disabled(viewModel.selectedItems.isEmpty)
            }
        }
    }
}
