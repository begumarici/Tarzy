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
    @State private var viewModel = LogWearViewModel()

    private var loggedOutfitIDs: Set<PersistentIdentifier> {
        viewModel.loggedOutfitIDs(from: wearEntries, for: date)
    }

    var body: some View {
        NavigationStack {
            Group {
                if outfits.isEmpty {
                    ContentUnavailableView(
                        "No Outfits",
                        systemImage: "tshirt",
                        description: Text("Create an outfit in the Outfits tab first.")
                    )
                } else {
                    ScrollView {
                        LazyVGrid(columns: [GridItem(.adaptive(minimum: 150), spacing: 16)], spacing: 16) {
                            ForEach(outfits) { outfit in
                                let alreadyLogged = loggedOutfitIDs.contains(outfit.id)

                                Button {
                                    viewModel.logOutfit(outfit, date: date, context: modelContext) {
                                        isPresented = false
                                    }
                                } label: {
                                    OutfitCard(outfit: outfit, showName: true, isCompact: true)
                                        .opacity(alreadyLogged ? 0.4 : 1.0)
                                        .overlay(
                                            alreadyLogged ?
                                            RoundedRectangle(cornerRadius: 12)
                                                .fill(Color.clear)
                                                .overlay(
                                                    Label("Added", systemImage: "checkmark.circle.fill")
                                                        .font(.caption)
                                                        .fontWeight(.semibold)
                                                        .foregroundStyle(.white)
                                                        .padding(6)
                                                        .background(Color.green.opacity(0.8))
                                                        .clipShape(Capsule())
                                                        .padding(8),
                                                    alignment: .topTrailing
                                                )
                                            : nil
                                        )
                                }
                                .buttonStyle(.plain)
                                .disabled(alreadyLogged)
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Log for \(date.formatted(date: .abbreviated, time: .omitted))")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { isPresented = false }
                }
            }
        }
    }
}
