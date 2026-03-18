// HomeView.swift

import SwiftUI
import SwiftData
import CoreLocation

struct HomeView: View {

    @State private var viewModel = HomeViewModel()
    @State private var locationManager = LocationManager()
    @Query private var wearEntries: [WearEntry]
    @Query(sort: \Outfit.createdAt, order: .reverse) private var outfits: [Outfit]
    @Query private var clothingItems: [ClothingItem]

    @State private var showAddClothing = false
    @State private var showAddOutfit = false
    @State private var showOutfitList = false
    @State private var selectedOutfit: Outfit? = nil

    @Environment(\.modelContext) private var context

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {

                    // header: visible in every state
                    HomeHeaderView(
                        greeting: viewModel.greeting,
                        dateString: viewModel.dateString,
                    )

                    // MARK: - State Switch
                    switch viewModel.homeState {
                    case .empty:
                        emptySection
                    case .partial:
                        partialSection
                    case .ready:
                        readySection
                    }
                }
            }
            .background(Color.themeBg)
            .task {
                locationManager.requestLocation()
            }
            .onChange(of: locationManager.location) { _, newLocation in
                guard let location = newLocation else { return }
                Task {
                    await viewModel.fetchWeather(for: location)
                }
            }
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
            .sheet(item: $selectedOutfit) { outfit in
                OutfitDetailView(outfit: outfit)
            }
            .navigationBarHidden(true)
        }
    }

    // MARK: - Empty Section
    /// 0 outfit
    private var emptySection: some View {
        VStack(spacing: 0) {
            OnboardingChecklistView(
                clothingItems: clothingItems,
                outfits: outfits,
                onAddClothing: { showAddClothing = true },
                onCreateOutfit: { showAddOutfit = true }
            )
        }
    }

    // MARK: - Partial Section
    /// 1 - 4 outfit
    private var partialSection: some View {
        VStack(spacing: 0) {
            
            // today card
            TodayCardView(
                todayState: viewModel.todayState,
                onWearIt: { outfit in
                    viewModel.confirmSuggestion(outfit, context: context)
                },
                onShowAnother: {
                    viewModel.showNextSuggestion()
                },
                onChangeTapped: {
                    viewModel.changeTodaysOutfit(context: context)
                }
            )

            // nudge
            NudgeCardView(message: viewModel.nudgeMessage)
                .padding(.horizontal, 20)
                .padding(.bottom, 12)

            quickActions

            Divider()
                .padding(.horizontal, 20)
                .padding(.vertical, 8)

            outfitsSection
        }
    }

    // MARK: - Ready Section
    /// 5+ outfit
    private var readySection: some View {
        VStack(spacing: 0) {
            
            // weather card
            if !viewModel.temperature.isEmpty {
                WeatherCardView(
                    temperature: viewModel.temperature,
                    condition: viewModel.weatherCondition,
                    suggestion: viewModel.weatherSuggestion
                )
                .padding(.horizontal, 20)
                .padding(.bottom, 12)
            }

            // today card
            TodayCardView(
                todayState: viewModel.todayState,
                onWearIt: { outfit in
                    viewModel.confirmSuggestion(outfit, context: context)
                },
                onShowAnother: {
                    viewModel.showNextSuggestion()
                },
                onChangeTapped: {
                    viewModel.changeTodaysOutfit(context: context)
                }
            )

            // quick actions
            quickActions

            // forgotten outfit: only show if it's available
            if let forgotten = viewModel.forgottenOutfit {
                ForgottenOutfitCardView(outfit: forgotten) {
                    viewModel.confirmSuggestion(forgotten, context: context)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 12)
            }

            Divider()
                .padding(.horizontal, 20)
                .padding(.vertical, 8)

            outfitsSection

            Divider()
                .padding(.horizontal, 20)
                .padding(.vertical, 8)

            wardrobeStatsSection
        }
    }

    // MARK: - Shared Sections
    /// these three computed properties are used in common in all states
    private var quickActions: some View {
        HStack(spacing: 10) {
            QuickActionButton(icon: "hanger", label: "Add Clothing") {
                showAddClothing = true
            }
            QuickActionButton(icon: "tshirt", label: "Create Outfit") {
                showAddOutfit = true
            }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
    }

    private var outfitsSection: some View {
        OutfitsSectionView(
            outfits: outfits,
            onOutfitTapped: { selectedOutfit = $0 },
            onSeeAllTapped: { showOutfitList = true }
        )
    }

    private var wardrobeStatsSection: some View {
        WardrobeStatsSectionView(
            clothingItems: Array(clothingItems),
            outfits: Array(outfits),
            wearEntries: Array(wearEntries)
        )
        .padding(.bottom, 20)
    }
}
