//
//  AddOutfitView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 25.01.2026.
//

import SwiftUI

struct AddOutfitView: View {
    @Binding var isPresented: Bool
    @State private var viewModel = AddOutfitViewModel()
    
    var body: some View {
        NavigationStack {
            OutfitSelectionView(viewModel: viewModel, isPresented: $isPresented)
        }
    }
}
