//
//  CalendarView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 18.02.2026.
//

import SwiftUI
import SwiftData

struct CalendarView: View {

    @State private var viewModel = CalendarViewModel()
    @Query private var wearEntries: [WearEntry]
    @Environment(\.modelContext) private var modelContext

    @State private var showLogSheet = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {

                    CalendarHeaderView(
                        weekTitle: viewModel.weekTitle,
                        isCurrentWeek: viewModel.isCurrentWeek,
                        onPrevious: { viewModel.goToPreviousWeek() },
                        onNext: { viewModel.goToNextWeek() }
                    )

                    WeekStripView(
                        weekDates: viewModel.weekDates,
                        selectedDate: viewModel.selectedDate,
                        wearEntries: wearEntries,
                        onDateTapped: { viewModel.selectedDate = $0 }
                    )

                    Divider()
                        .padding(.horizontal, 20)
                        .padding(.vertical, 8)

                    SelectedDayView(
                        selectedDate: viewModel.selectedDate,
                        entries: viewModel.selectedDayEntries(from: wearEntries),
                        onLogTapped: { showLogSheet = true },
                        onDelete: { entry in
                            WearService.removeWear(entry, context: modelContext)
                        }
                    )

                    Divider()
                        .padding(.horizontal, 20)
                        .padding(.vertical, 8)

                    CalendarStatsView(
                        loggedDays: viewModel.loggedDaysCount(from: wearEntries),
                        outfitsWorn: viewModel.weeklyOutfitCount(from: wearEntries)
                    )
                }
            }
            .background(Color.themeBg)
            .navigationBarHidden(true)
            .sheet(isPresented: $showLogSheet) {
                LogWearSheet(
                    date: viewModel.selectedDate,
                    isPresented: $showLogSheet
                )
                .presentationDetents([.medium, .large])
            }
        }
    }
}
