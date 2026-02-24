//
//  CalendarView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 18.02.2026.
//

import SwiftUI
import SwiftData

struct CalendarView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var wearEntries: [WearEntry]

    @State private var viewModel = CalendarViewModel()

    private let columns = Array(repeating: GridItem(.flexible()), count: 7)
    private let cellHeight: CGFloat = 46

    private var todaysEntries: [WearEntry] {
        viewModel.entriesForSelectedDate(from: wearEntries)
    }

    var body: some View {
        NavigationStack {
            List {
                // MARK: - Calendar Grid
                calendarGrid
                    .padding(.bottom, 4)
                    .padding(.horizontal, 20)
                    .listRowInsets(EdgeInsets())
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)

                // MARK: - Entries Section
                Section {
                    if todaysEntries.isEmpty {
                        ContentUnavailableView(
                            "No logs for this day",
                            systemImage: "hanger",
                            description: Text("Tap 'Log Outfit' to add what you wore.")
                        )
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)
                        .frame(height: 200)
                    } else {
                        ForEach(todaysEntries) { entry in
                            ZStack {
                                NavigationLink(destination: OutfitDetailView(outfit: entry.outfit)) {
                                    EmptyView()
                                }
                                .opacity(0)
                                entryCardContent(entry)
                            }
                            .listRowSeparator(.hidden)
                            .listRowBackground(Color.clear)
                            .listRowInsets(EdgeInsets(top: 6, leading: 20, bottom: 6, trailing: 20))
                            .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                Button(role: .destructive) {
                                    viewModel.entryToDelete = entry
                                    viewModel.showDeleteAlert = true
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                        }
                    }
                } header: {
                    dayHeader
                }
            }
            .listStyle(.plain)
            .listSectionSpacing(0)
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Calendar")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $viewModel.showingLogSheet) {
                LogWearSheet(date: viewModel.selectedDate, isPresented: $viewModel.showingLogSheet)
                    .presentationDetents([.medium, .large])
            }
            .alert("Delete Log?", isPresented: $viewModel.showDeleteAlert, presenting: viewModel.entryToDelete) { entry in
                Button("Cancel", role: .cancel) { viewModel.entryToDelete = nil }
                Button("Delete", role: .destructive) {
                    viewModel.deleteEntry(entry, context: modelContext)
                }
            } message: { entry in
                Text("Remove the log for '\(entry.outfit.name)'?")
            }
        }
    }

    // MARK: - Calendar Grid
    private var calendarGrid: some View {
        VStack(spacing: 10) {
            // Month Header
            HStack {
                VStack(alignment: .leading) {
                    Text(viewModel.currentMonth.formatted(.dateTime.year()))
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundStyle(.secondary)
                    Text(viewModel.currentMonth.formatted(.dateTime.month(.wide)))
                        .font(.largeTitle)
                        .fontWeight(.bold)
                }
                Spacer()
                HStack(spacing: 16) {
                    Button { viewModel.changeMonth(by: -1) } label: {
                        Image(systemName: "chevron.left")
                            .fontWeight(.bold)
                            .frame(width: 32, height: 32)
                            .background(Color(.secondarySystemBackground))
                            .clipShape(Circle())
                    }
                    .buttonStyle(.plain)

                    Button { viewModel.changeMonth(by: 1) } label: {
                        Image(systemName: "chevron.right")
                            .fontWeight(.bold)
                            .frame(width: 32, height: 32)
                            .background(Color(.secondarySystemBackground))
                            .clipShape(Circle())
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.top, 10)

            // Weekday Headers
            HStack {
                ForEach(["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"], id: \.self) { day in
                    Text(day)
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundStyle(.tertiary)
                        .frame(maxWidth: .infinity)
                }
            }

            // Day Grid
            let days = viewModel.paddedDays()
            LazyVGrid(columns: columns, spacing: 0) {
                ForEach(0..<42, id: \.self) { index in
                    if index < days.count, let date = days[index] {
                        dayCell(for: date)
                    } else {
                        Color.clear
                            .frame(height: cellHeight)
                            .frame(maxWidth: .infinity)
                    }
                }
            }
            .frame(height: cellHeight * 6)
        }
    }

    // MARK: - Day Cell
    private func dayCell(for date: Date) -> some View {
        let isSelected = date.isSameDay(as: viewModel.selectedDate)
        let hasEntry = wearEntries.contains { $0.date.isSameDay(as: date) }
        let isToday = date.isToday

        return Button {
            viewModel.selectedDate = date
        } label: {
            VStack(spacing: 4) {
                Text(date.dayString())
                    .font(.system(size: 15, weight: isSelected ? .bold : .medium))
                    .foregroundStyle(isSelected ? .white : .primary)
                    .frame(width: 34, height: 34)
                    .background(
                        Group {
                            if isSelected {
                                RoundedRectangle(cornerRadius: 10).fill(Color.blue)
                            } else if isToday {
                                RoundedRectangle(cornerRadius: 10).fill(Color.blue.opacity(0.1))
                            }
                        }
                    )

                Circle()
                    .fill(hasEntry ? (isSelected ? Color.blue.opacity(0.5) : Color.blue) : Color.clear)
                    .frame(width: 4, height: 4)
            }
            .frame(height: cellHeight)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }

    // MARK: - Day Header
    private var dayHeader: some View {
        HStack {
            Text(viewModel.selectedDate.formatted(date: .complete, time: .omitted))
                .font(.headline)
                .foregroundStyle(.secondary)
            Spacer()
            Button { viewModel.showingLogSheet = true } label: {
                Label("Log Outfit", systemImage: "plus")
                    .font(.footnote)
                    .fontWeight(.bold)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.blue)
                    .foregroundStyle(.white)
                    .clipShape(Capsule())
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 8)
        .padding(.top, 4)
        .background(Color(.systemGroupedBackground))
        .listRowInsets(EdgeInsets())
    }

    // MARK: - Entry Card
    private func entryCardContent(_ entry: WearEntry) -> some View {
        HStack(spacing: 16) {
            ZStack {
                Color(.systemGray6)
                OutfitCard(outfit: entry.outfit, showName: false, isCompact: true)
                    .scaleEffect(0.8)
            }
            .frame(width: 80, height: 100)
            .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 6) {
                Text(entry.outfit.name)
                    .font(.headline)
                    .foregroundStyle(.primary)

                HStack(spacing: 6) {
                    if let season = entry.outfit.season {
                        HStack(spacing: 4) {
                            Image(systemName: season.icon)
                            Text(season.rawValue)
                        }
                        .font(.caption2)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(season.color.opacity(0.1))
                        .foregroundStyle(season.color)
                        .clipShape(Capsule())
                    }
                    if let occasion = entry.outfit.occasion {
                        HStack(spacing: 4) {
                            Image(systemName: occasion.icon)
                            Text(occasion.rawValue)
                        }
                        .font(.caption2)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Color.blue.opacity(0.1))
                        .foregroundStyle(.blue)
                        .clipShape(Capsule())
                    }
                }

                if let notes = entry.notes, !notes.isEmpty {
                    Text(notes)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }
            }
            Spacer()
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .padding(12)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}
