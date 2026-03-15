//
//  HomeView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 7.03.2026.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    @State private var viewModel = HomeViewModel()
    @Query private var wearEntries: [WearEntry]
    @Query(sort: \Outfit.createdAt, order: .reverse) private var outfits: [Outfit]

    @State private var selectedDate: Date? = nil
    @State private var showLogSheet = false
    @State private var showOutfitList = false
    @State private var selectedOutfit: Outfit? = nil
    @State private var showAddClothing = false
    @State private var showAddOutfit = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {

                    HomeHeaderView(
                        greeting: viewModel.greeting,
                        dateString: viewModel.dateString,
                        onAddClothing: { showAddClothing = true },
                        onCreateOutfit: { showAddOutfit = true }
                    )

                    // MARK: - This Week
                    SectionHeaderView(title: "This Week")

                    WeekStripView(
                        days: viewModel.weekDays,
                        onDayTapped: { day in
                            guard !day.isInFuture else { return }
                            selectedDate = day.date
                            showLogSheet = true
                        }
                    )

                    Divider()
                        .padding(.horizontal, 20)
                        .padding(.top, 8)

                    // MARK: - My Outfits
                    OutfitsSectionView(
                        outfits: viewModel.outfits,
                        onOutfitTapped: { outfit in
                            selectedOutfit = outfit
                        },
                        onSeeAllTapped: {
                            showOutfitList = true
                        }
                    )
                    
                    Divider()
                        .padding(.horizontal, 20)
                        .padding(.top, 8)
                }
            }
            .background(Color.themeBg)
            .onAppear {
                viewModel.update(wearEntries: wearEntries, outfits: outfits)
            }
            .onChange(of: wearEntries) {
                viewModel.update(wearEntries: wearEntries, outfits: outfits)
            }
            .onChange(of: outfits) {
                viewModel.update(wearEntries: wearEntries, outfits: outfits)
            }
            .sheet(isPresented: $showAddClothing) {
                AddClothingView()
            }
            .sheet(isPresented: $showAddOutfit) {
                AddOutfitView(isPresented: $showAddOutfit)
            }
            .sheet(isPresented: $showLogSheet) {
                if let date = selectedDate {
                    LogWearSheet(date: date, isPresented: $showLogSheet)
                }
            }
            .navigationDestination(isPresented: $showOutfitList) {
                OutfitListView()
            }
            .navigationDestination(item: $selectedOutfit) { outfit in
                OutfitDetailView(outfit: outfit)
            }
        }
    }
}
