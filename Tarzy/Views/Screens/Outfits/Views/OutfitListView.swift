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

                        // Occasion Filter
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                FilterChip(title: "All Occasions", icon: "star.square", isSelected: viewModel.selectedOccasion == nil, color: .gray) {
                                    viewModel.selectedOccasion = nil
                                }
                                ForEach(Occasion.allCases, id: \.self) { occasion in
                                    FilterChip(title: occasion.rawValue, icon: occasion.icon, isSelected: viewModel.selectedOccasion == occasion, color: .blue) {
                                        viewModel.selectOccasion(occasion)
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
