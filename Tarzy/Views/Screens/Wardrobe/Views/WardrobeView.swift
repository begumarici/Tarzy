//
//  WardrobeView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 25.01.2026.
//

import SwiftUI
import SwiftData

struct WardrobeView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \ClothingItem.createdAt, order: .reverse) private var items: [ClothingItem]
    @State private var viewModel = WardrobeViewModel()

    private var filteredItems: [ClothingItem] {
        viewModel.filterItems(items)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                if !items.isEmpty {
                    VStack(spacing: 0) {
                        // Category Filter
                        FilterScrollView(
                            items: ClothingCategory.allCases,
                            selectedItem: viewModel.selectedCategory,
                            allTitle: "All",
                            allIcon: "square.grid.2x2",
                            onSelectAll: { viewModel.selectedCategory = nil },
                            itemTitle: { $0.rawValue },
                            itemIcon: { _ in nil },
                            itemColor: { $0.color },
                            onSelectItem: { viewModel.selectCategory($0) }
                        )

                        Divider()

                        // Season Filter
                        FilterScrollView(
                            items: Season.allCases,
                            selectedItem: viewModel.selectedSeason,
                            allTitle: "All Seasons",
                            allIcon: "globe",
                            onSelectAll: { viewModel.selectedSeason = nil },
                            itemTitle: { $0.rawValue },
                            itemIcon: { $0.icon },
                            itemColor: { $0.color },
                            onSelectItem: { viewModel.selectSeason($0) }
                        )

                        Divider()
                    }
                    .background(Color(.systemBackground))
                }

                if filteredItems.isEmpty {
                    if items.isEmpty {
                        ContentUnavailableView("No Items Yet", systemImage: "hanger", description: Text("Tap + to add your first clothing item."))
                    } else {
                        ContentUnavailableView("No Results", systemImage: "magnifyingglass", description: Text("Try a different category or search term."))
                    }
                } else {
                    ScrollView {
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                            ForEach(filteredItems) { item in
                                NavigationLink {
                                    ClothingDetailView(item: item)
                                } label: {
                                    ClothingItemCard(item: item)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("My Wardrobe")
            .searchable(text: $viewModel.searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search Items")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button { viewModel.showingAddSheet = true } label: {
                        Image(systemName: "plus.circle.fill").font(.title2)
                    }
                }
            }
            .sheet(isPresented: $viewModel.showingAddSheet) {
                AddClothingView()
            }
        }
    }
}
