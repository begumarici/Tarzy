//
//  OutfitCanvasView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 22.04.2026.
//

import SwiftUI
 
// MARK: - CanvasItem
struct CanvasItem: Identifiable {
    let id = UUID()
    let image: UIImage
    let name: String
    var position: CGSize
    var scale: CGFloat
    var rotation: Angle
    var zIndex: Double
}

// MARK: - OutfitCanvasView
struct OutfitCanvasView: View {
 
    @Bindable var viewModel: AddOutfitViewModel
    @Binding var isPresented: Bool
 
    @State private var items: [CanvasItem] = []
    @State private var selectedId: UUID? = nil
    @State private var backgroundColor: Color = Color(red: 0.96, green: 0.94, blue: 0.91)
    @State private var navigateToFinalize = false
 
    private let backgroundColors: [Color] = [
        Color(red: 0.96, green: 0.94, blue: 0.91),
        Color(red: 0.90, green: 0.93, blue: 0.96),
        Color(red: 0.91, green: 0.95, blue: 0.91),
        Color(red: 0.96, green: 0.91, blue: 0.93),
        Color(red: 0.17, green: 0.17, blue: 0.16),
    ]
 
    // MARK: - Body
    var body: some View {
        VStack(spacing: 0) {
            canvas
            toolbar
        }
        .background(Color(UIColor.systemGroupedBackground))
        .navigationTitle("Arrange Outfit")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button {
                    selectedId = nil
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
                        viewModel.canvasSnapshot = renderCanvas()
                        navigateToFinalize = true
                    }
                } label: {
                    Text("Next")
                        .fontWeight(.semibold)
                        .foregroundStyle(Color.themeAccent)
                }
            }
        }
        .navigationDestination(isPresented: $navigateToFinalize) {
            OutfitFinalizeView(viewModel: viewModel, existingOutfit: nil, isPresented: $isPresented)
        }
        .onAppear { setupItems() }
    }
 
    // MARK: - Canvas
    private var canvas: some View {
        GeometryReader { _ in
            ZStack {
                backgroundColor
                    .onTapGesture { selectedId = nil }
 
                ForEach(items.sorted(by: { $0.zIndex < $1.zIndex })) { item in
                    CanvasItemView(
                        item: itemBinding(for: item.id),
                        isSelected: selectedId == item.id,
                        onSelect: { selectedId = item.id }
                    )
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .padding(16)
        }
        .frame(height: 420)
    }
 
    // MARK: - Toolbar
    private var toolbar: some View {
        VStack(spacing: 0) {
            Divider()
            HStack(spacing: 10) {
                Text("BG")
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundStyle(Color.themeTextSoft)
 
                ForEach(backgroundColors.indices, id: \.self) { i in
                    Circle()
                        .fill(backgroundColors[i])
                        .frame(width: 26, height: 26)
                        .overlay(Circle().stroke(Color.themeAccent, lineWidth: backgroundColor == backgroundColors[i] ? 2 : 0))
                        .onTapGesture { backgroundColor = backgroundColors[i] }
                }
 
                Spacer()
 
                if let id = selectedId {
                    Button { bringForward(id: id) } label: {
                        Text("Front").font(.caption).fontWeight(.medium)
                            .padding(.horizontal, 10).padding(.vertical, 6)
                            .background(Color.themeSurface)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .foregroundStyle(Color.themeText)
                    }
                    Button { sendBackward(id: id) } label: {
                        Text("Back").font(.caption).fontWeight(.medium)
                            .padding(.horizontal, 10).padding(.vertical, 6)
                            .background(Color.themeSurface)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .foregroundStyle(Color.themeText)
                    }
                    Button { deleteItem(id: id) } label: {
                        Image(systemName: "trash").font(.system(size: 13))
                            .padding(7)
                            .background(Color.themeWarnSoft)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .foregroundStyle(Color.themeWarn)
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
        }
    }
 
    // MARK: - Setup
    private func setupItems() {
        var zIndex: Double = 0
        items = viewModel.selectedItems
            .sorted { $0.category.rawValue < $1.category.rawValue }
            .compactMap { item in
                guard let image = ImageService.shared.loadImage(filename: item.imagePath) else { return nil }
                let canvasItem = CanvasItem(
                    image: image,
                    name: item.name,
                    position: defaultPosition(for: item.category),
                    scale: defaultScale(for: item.category),
                    rotation: .zero,
                    zIndex: zIndex
                )
                zIndex += 1
                return canvasItem
            }
    }
 
    private func defaultPosition(for category: ClothingCategory) -> CGSize {
        switch category {
        case .outerwear:   return CGSize(width: 0, height: -130)
        case .top:         return CGSize(width: 0, height: -55)
        case .dress:       return CGSize(width: 0, height: -10)
        case .bottom:      return CGSize(width: 0, height: 65)
        case .shoes:       return CGSize(width: 0, height: 160)
        case .accessories: return CGSize(width: -90, height: 0)
        }
    }
 
    private func defaultScale(for category: ClothingCategory) -> CGFloat {
        switch category {
        case .outerwear:   return 0.85
        case .top:         return 0.75
        case .dress:       return 0.90
        case .bottom:      return 0.80
        case .shoes:       return 0.55
        case .accessories: return 0.45
        }
    }
 
    // MARK: - Render
    private func renderCanvas() -> UIImage {
        let size = CGSize(width: 358, height: 420)
        let renderer = UIGraphicsImageRenderer(size: size)
        return renderer.image { ctx in
            UIColor(backgroundColor).setFill()
            ctx.fill(CGRect(origin: .zero, size: size))
 
            let center = CGPoint(x: size.width / 2, y: size.height / 2)
            let baseSize: CGFloat = 160
 
            for item in items.sorted(by: { $0.zIndex < $1.zIndex }) {
                let imgSize = item.image.size
                guard imgSize.width > 0, imgSize.height > 0 else { continue }
                let ratio = min(baseSize / imgSize.width, baseSize / imgSize.height)
                let fittedWidth = imgSize.width * ratio
                let fittedHeight = imgSize.height * ratio
 
                ctx.cgContext.saveGState()
                ctx.cgContext.translateBy(x: center.x + item.position.width, y: center.y + item.position.height)
                ctx.cgContext.rotate(by: CGFloat(item.rotation.radians))
                ctx.cgContext.scaleBy(x: item.scale, y: item.scale)
                item.image.draw(in: CGRect(x: -fittedWidth/2, y: -fittedHeight/2, width: fittedWidth, height: fittedHeight))
                ctx.cgContext.restoreGState()
            }
        }
    }
 
    // MARK: - Helpers
    private func itemBinding(for id: UUID) -> Binding<CanvasItem> {
        guard let index = items.firstIndex(where: { $0.id == id }) else { fatalError("CanvasItem not found") }
        return $items[index]
    }
 
    private func bringForward(id: UUID) {
        guard let index = items.firstIndex(where: { $0.id == id }) else { return }
        items[index].zIndex = (items.map(\.zIndex).max() ?? 0) + 1
        normalizeZIndices()
    }
 
    private func sendBackward(id: UUID) {
        guard let index = items.firstIndex(where: { $0.id == id }) else { return }
        items[index].zIndex = (items.map(\.zIndex).min() ?? 0) - 1
        normalizeZIndices()
    }

    private func normalizeZIndices() {
        let sorted = items.sorted { $0.zIndex < $1.zIndex }
        for (i, item) in sorted.enumerated() {
            if let index = items.firstIndex(where: { $0.id == item.id }) {
                items[index].zIndex = Double(i + 1)
            }
        }
    }
 
    private func deleteItem(id: UUID) {
        items.removeAll { $0.id == id }
        selectedId = nil
    }
}
 
// MARK: - CanvasItemView
struct CanvasItemView: View {
 
    @Binding var item: CanvasItem
    let isSelected: Bool
    let onSelect: () -> Void
 
    @GestureState private var dragDelta: CGSize = .zero
    @GestureState private var scaleDelta: CGFloat = 1.0
    @GestureState private var rotationDelta: Angle = .zero
 
    // MARK: - Body
    var body: some View {
        Image(uiImage: item.image)
            .resizable()
            .scaledToFit()
            .frame(width: 160, height: 160)
            .scaleEffect(item.scale * scaleDelta)
            .rotationEffect(item.rotation + rotationDelta)
            .offset(x: item.position.width + dragDelta.width, y: item.position.height + dragDelta.height)
            .opacity(isSelected ? 0.75 : 1.0)
            .zIndex(item.zIndex)
            .onTapGesture { onSelect() }
            .gesture(DragGesture()
                .updating($dragDelta) { v, s, _ in s = v.translation }
                .onEnded { v in
                    item.position.width += v.translation.width
                    item.position.height += v.translation.height
                    onSelect()
                }, including: isSelected ? .all : .none)
            .simultaneousGesture(MagnificationGesture()
                .updating($scaleDelta) { v, s, _ in s = v }
                .onEnded { v in item.scale = min(max(item.scale * v, 0.2), 3.0) },
                including: isSelected ? .all : .none)
            .simultaneousGesture(RotationGesture()
                .updating($rotationDelta) { v, s, _ in s = v }
                .onEnded { v in item.rotation += v },
                including: isSelected ? .all : .none)
    }
}
