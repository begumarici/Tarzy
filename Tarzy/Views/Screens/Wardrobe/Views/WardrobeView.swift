//
//  WardrobeView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 25.01.2026.
//

import SwiftUI
import SwiftData

struct WardrobeView: View {
    
    @State private var viewModel = WardrobeViewModel()
    @State private var outfitListViewModel = OutfitListViewModel()
    
    @Query(sort: \ClothingItem.createdAt, order: .reverse) private var items: [ClothingItem]
    @Query(sort: \Outfit.createdAt, order: .reverse) private var outfits: [Outfit]
    
    private var filteredItems: [ClothingItem] {
        viewModel.filterItems(items)
    }
    
    private var filteredOutfits: [Outfit] {
        outfitListViewModel.filterOutfits(outfits)
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                
                // MARK: - Header
                wardrobeHeader
                
                // MARK: - Segmented Control
                segmentedControl
                
                // MARK: - Filter Panel
                if viewModel.isFilterVisible {
                    filterPanel
                        .transition(.move(edge: .top).combined(with: .opacity))
                }
                
                Divider()
                
                // MARK: - Content
                switch viewModel.selectedTab {
                case .wardrobe:
                    wardrobeContent
                case .outfits:
                    outfitsContent
                }
            }
            .background(Color.themeBg)
            .navigationBarHidden(true)
            .sheet(isPresented: $viewModel.showAddClothingSheet) {
                AddClothingView()
            }
            .sheet(isPresented: $viewModel.showAddOutfitSheet) {
                AddOutfitView(isPresented: $viewModel.showAddOutfitSheet)
            }
        }
    }
    
    // MARK: - Header
    private var wardrobeHeader: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Wardrobe")
                    .font(.custom("DMSans-Regular", size: 26))
                    .foregroundStyle(Color.themeText)
            }
            
            Spacer()
            
            // Filter button
            Button {
                viewModel.toggleFilter()
            } label: {
                HStack(spacing: 4) {
                    Image(systemName: "slider.horizontal.3")
                        .font(.system(size: 13, weight: .medium))
                    Text("Filter")
                        .font(.custom("DMSans-SemiBold", size: 12))
                }
                .foregroundStyle(viewModel.isFilterVisible ? .white : Color.themeAccent)
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
                .background( viewModel.isFilterVisible ? Color.themeAccent : Color.themeSurface )
                .clipShape(RoundedRectangle(cornerRadius: 9))
                .overlay(
                    RoundedRectangle(cornerRadius: 9)
                        .strokeBorder(Color.themeBorder, lineWidth: 1.5))
            }
            
            
            // + Button
            Button {
                if viewModel.selectedTab == .wardrobe {
                    viewModel.showAddClothingSheet = true
                } else {
                    viewModel.showAddOutfitSheet = true
                }
            } label: {
                Image(systemName: "plus")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 32, height: 32)
                    .background(Color.themeAccent)
                    .clipShape(RoundedRectangle(cornerRadius: 9))
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 12)
    }
    
    // MARK: - Segmented Control
    private var segmentedControl: some View {
        HStack(spacing: 0) {
            tabButton(title: "Wardrobe", tab: .wardrobe)
            tabButton(title: "Outfits", tab: .outfits)
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
    }
    
    private func tabButton(title: String, tab: WardrobeViewModel.Tab) -> some View {
        let isSelected = viewModel.selectedTab == tab
        return Button {
            withAnimation(.easeInOut(duration: 0.15)) {
                viewModel.selectedTab = tab
                viewModel.onTabChange()
            }
        } label: {
            Text(title)
                .font(.custom("DMSans-SemiBold", size: 13))
                .foregroundStyle(isSelected ? .white : Color.themeTextSoft)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(isSelected ? Color.themeAccent : Color.themeSurface)
                .clipShape(RoundedRectangle(cornerRadius: 9))
                .overlay(
                    RoundedRectangle(cornerRadius: 9)
                        .strokeBorder(Color.themeBorder, lineWidth: 1.5)
                )
        }
    }
    
    // MARK: - Filter Panel
    @ViewBuilder
    private var filterPanel: some View {
        VStack(spacing: 0) {
            if viewModel.selectedTab == .wardrobe {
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

            } else {
                // Season Filter
                FilterScrollView(
                    items: Season.allCases,
                    selectedItem: outfitListViewModel.selectedSeason,
                    allTitle: "All Seasons",
                    allIcon: "globe",
                    onSelectAll: { outfitListViewModel.selectedSeason = nil },
                    itemTitle: { $0.rawValue },
                    itemIcon: { $0.icon },
                    itemColor: { $0.color },
                    onSelectItem: { outfitListViewModel.selectSeason($0) }
                )

                Divider()

                // Occasion Filter
                FilterScrollView(
                    items: Occasion.allCases,
                    selectedItem: outfitListViewModel.selectedOccasion,
                    allTitle: "All Occasions",
                    allIcon: "star.square",
                    onSelectAll: { outfitListViewModel.selectedOccasion = nil },
                    itemTitle: { $0.rawValue },
                    itemIcon: { $0.icon },
                    itemColor: { $0.color },
                    onSelectItem: { outfitListViewModel.selectOccasion($0) }
                )
            }

            Divider()
        }
        .background(Color.themeBg)
    }
    
    // MARK: - Wardrobe Content
    private var wardrobeContent: some View {
        Group {
            if filteredItems.isEmpty {
                if items.isEmpty {
                    ContentUnavailableView(
                        "No Items Yet",
                        systemImage: "hanger",
                        description: Text("Tap + to add your first clothing item.")
                    )
                } else {
                    ContentUnavailableView(
                        "No Results",
                        systemImage: "magnifyingglass",
                        description: Text("Try a different filter.")
                    )
                }
            } else {
                ScrollView {
                    LazyVGrid(
                        columns: [GridItem(.flexible(), spacing: 16),
                                  GridItem(.flexible(), spacing: 16)],
                        spacing: 16
                    ) {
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
    }

    // MARK: - Outfits Content
    private var outfitsContent: some View {
        Group {
            if filteredOutfits.isEmpty {
                if outfits.isEmpty {
                    ContentUnavailableView(
                        "No Outfits Yet",
                        systemImage: "tshirt.fill",
                        description: Text("Tap + to create your first look.")
                    )
                } else {
                    ContentUnavailableView(
                        "No Results",
                        systemImage: "magnifyingglass",
                        description: Text("Try a different filter.")
                    )
                }
            } else {
                ScrollView {
                    LazyVGrid(
                        columns: [GridItem(.flexible(), spacing: 16),
                                  GridItem(.flexible(), spacing: 16)],
                        spacing: 16
                    ) {
                        ForEach(filteredOutfits) { outfit in
                            NavigationLink {
                                OutfitDetailView(outfit: outfit)
                            } label: {
                                OutfitCard(outfit: outfit, showName: true, isCompact: true)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                }
            }
        }
    }
}
