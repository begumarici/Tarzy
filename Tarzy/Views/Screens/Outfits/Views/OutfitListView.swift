//
//  OutfitListView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 26.01.2026.
//

import SwiftUI
import SwiftData

struct OutfitListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Outfit.createdAt, order: .reverse) private var outfits: [Outfit]
    @State private var viewModel = OutfitListViewModel()

    private var filteredOutfits: [Outfit] {
        viewModel.filterOutfits(outfits)
    }

    private let columns = [GridItem(.flexible(), spacing: 16), GridItem(.flexible(), spacing: 16)]

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                if !outfits.isEmpty {
                    VStack(spacing: 0) {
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

                        // Occasion Filter
                        FilterScrollView(
                            items: Occasion.allCases,
                            selectedItem: viewModel.selectedOccasion,
                            allTitle: "All Occasions",
                            allIcon: "star.square",
                            onSelectAll: { viewModel.selectedOccasion = nil },
                            itemTitle: { $0.rawValue },
                            itemIcon: { $0.icon },
                            itemColor: { _ in .blue },
                            onSelectItem: { viewModel.selectOccasion($0) }
                        )

                        Divider()
                    }
                    .background(Color(.systemBackground))
                }

                ScrollView {
                    if filteredOutfits.isEmpty {
                        if outfits.isEmpty {
                            ContentUnavailableView("No Outfits Yet", systemImage: "tshirt.fill", description: Text("Tap + to create your first look."))
                                .padding(.top, 50)
                        } else {
                            ContentUnavailableView("No Results", systemImage: "magnifyingglass", description: Text("Try changing your season or occasion filters."))
                                .padding(.top, 50)
                        }
                    } else {
                        LazyVGrid(columns: columns, spacing: 20) {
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
            .navigationTitle("My Outfits")
            .background(Color(.systemGroupedBackground))
            .searchable(text: $viewModel.searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search Outfits")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button { viewModel.showingAddOutfitSheet = true } label: {
                        Image(systemName: "plus.circle.fill").font(.title2)
                    }
                }
            }
            .sheet(isPresented: $viewModel.showingAddOutfitSheet) {
                AddOutfitView(isPresented: $viewModel.showingAddOutfitSheet)
            }
        }
    }
}
