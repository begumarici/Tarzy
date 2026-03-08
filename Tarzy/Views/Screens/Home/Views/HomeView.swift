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
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                HomeHeaderView(
                    greeting: viewModel.greeting,
                    dateString: viewModel.dateString,
                    onAddTapped: {}
                )
                
                // MARK: - This Week
                SectionHeaderView(title: "This Week")
                
                WeekStripView(
                    days: viewModel.weekDays,
                    onDayTapped: { day in
                        // TODO: - navigate
                    }
                )
            
                // MARK: - Sections below - coming soon
                
            }
        }
        .background(Color.themeBg)
        .onAppear {
            viewModel.update(wearEntries: wearEntries)
        }
        .onChange(of: wearEntries) {
            viewModel.update(wearEntries: wearEntries)
        }
    }
}
