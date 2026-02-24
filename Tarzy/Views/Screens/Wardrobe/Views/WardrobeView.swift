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
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                FilterChip(title: "All", icon: "square.grid.2x2", isSelected: viewModel.selectedCategory == nil, color: .gray) {
                                    viewModel.selectedCategory = nil
                                }
                                ForEach(ClothingCategory.allCases, id: \.self) { category in
                                    FilterChip(title: category.rawValue, isSelected: viewModel.selectedCategory == category, color: category.color) {
                                        viewModel.selectCategory(category)
                                    }
                                }
                            }
                            .padding(.horizontal)
                            .padding(.vertical, 10)
                        }

                        Divider()

                        // Season Filter
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                FilterChip(title: "All Seasons", icon: "globe", isSelected: viewModel.selectedSeason == nil, color: .gray) {
                                    viewModel.selectedSeason = nil
                                }
                                ForEach(Season.allCases, id: \.self) { season in
                                    FilterChip(title: season.rawValue, icon: season.icon, isSelected: viewModel.selectedSeason == season, color: season.color) {
                                        viewModel.selectSeason(season)
                                    }
                                }
                            }
                            .padding(.horizontal)
                            .padding(.vertical, 10)
                        }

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
