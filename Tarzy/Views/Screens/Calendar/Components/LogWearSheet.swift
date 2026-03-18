//
//  LogWearSheet.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 18.02.2026.
//

import SwiftUI
import SwiftData

struct LogWearSheet: View {
    let date: Date
    @Binding var isPresented: Bool

    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Outfit.createdAt, order: .reverse) private var outfits: [Outfit]
    @Query private var wearEntries: [WearEntry]

    private var loggedOutfitIDs: Set<PersistentIdentifier> {
        Set(wearEntries
            .filter { $0.date.isSameDay(as: date) }
            .map { $0.outfit.persistentModelID }
        )
    }

    var body: some View {
        NavigationStack {
            Group {
                if outfits.isEmpty {
                    ContentUnavailableView(
                        "No Outfits",
                        systemImage: "tshirt",
                        description: Text("Create an outfit first.")
                    )
                } else {
                    outfitGrid
                }
            }
            .navigationTitle(
                date.formatted(date: .abbreviated, time: .omitted)
            )
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { isPresented = false }
                }
            }
        }
    }

    // MARK: - Outfit Grid
    private var outfitGrid: some View {
        ScrollView {
            LazyVGrid(
                columns: [GridItem(.flexible(), spacing: 16),
                          GridItem(.flexible(), spacing: 16)],
                spacing: 16
            ) {
                ForEach(outfits) { outfit in
                    let alreadyLogged = loggedOutfitIDs
                        .contains(outfit.persistentModelID)

                    Button {
                        guard !alreadyLogged else { return }
                        WearService.addWear(
                            to: outfit,
                            date: date,
                            context: modelContext
                        )
                        isPresented = false
                    } label: {
                        OutfitCard(outfit: outfit, showName: true, isCompact: true)
                            .opacity(alreadyLogged ? 0.4 : 1.0)
                            .overlay(alignment: .topTrailing) {
                                if alreadyLogged {
                                    Label("Added", systemImage: "checkmark.circle.fill")
                                        .font(.caption)
                                        .fontWeight(.semibold)
                                        .foregroundStyle(.white)
                                        .padding(6)
                                        .background(Color.themeGreen.opacity(0.9))
                                        .clipShape(Capsule())
                                        .padding(8)
                                }
                            }
                    }
                    .buttonStyle(.plain)
                    .disabled(alreadyLogged)
                }
            }
            .padding()
        }
    }
}
