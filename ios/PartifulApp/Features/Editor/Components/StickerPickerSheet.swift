import SwiftUI

public struct StickerItem: Identifiable {
    public let id = UUID()
    public let name: String
    public let symbol: String
    public let category: String
}

public struct StickerPickerSheet: View {
    @ObservedObject var viewModel: CardEditorViewModel
    @Environment(\.dismiss) private var dismiss
    
    @State private var selectedCategory: String = "All"
    
    let categories = ["All", "Birthday", "Party & Drinks", "Music", "Love", "Festive"]
    
    let stickers: [StickerItem] = [
        // Birthday
        StickerItem(name: "Cake", symbol: "birthday.cake.fill", category: "Birthday"),
        StickerItem(name: "Balloon", symbol: "balloon.fill", category: "Birthday"),
        StickerItem(name: "Gift Box", symbol: "gift.fill", category: "Birthday"),
        StickerItem(name: "Crown", symbol: "crown.fill", category: "Birthday"),
        
        // Party & Drinks
        StickerItem(name: "Cocktail", symbol: "wineglass.fill", category: "Party & Drinks"),
        StickerItem(name: "Beer", symbol: "mug.fill", category: "Party & Drinks"),
        StickerItem(name: "Sparkles", symbol: "sparkles", category: "Party & Drinks"),
        StickerItem(name: "Flame", symbol: "flame.fill", category: "Party & Drinks"),
        
        // Music
        StickerItem(name: "Music Note", symbol: "music.note", category: "Music"),
        StickerItem(name: "Headphones", symbol: "headphones", category: "Music"),
        StickerItem(name: "Guitar", symbol: "guitars.fill", category: "Music"),
        StickerItem(name: "Speaker", symbol: "speaker.wave.3.fill", category: "Music"),
        
        // Love & Stars
        StickerItem(name: "Heart", symbol: "heart.fill", category: "Love"),
        StickerItem(name: "Star", symbol: "star.fill", category: "Love"),
        StickerItem(name: "Moon", symbol: "moon.stars.fill", category: "Love"),
        StickerItem(name: "Sun", symbol: "sun.max.fill", category: "Love"),
        
        // Festive
        StickerItem(name: "Grad Cap", symbol: "graduationcap.fill", category: "Festive"),
        StickerItem(name: "Snowflake", symbol: "snowflake", category: "Festive"),
        StickerItem(name: "Party Flag", symbol: "flag.fill", category: "Festive"),
        StickerItem(name: "Bell", symbol: "bell.fill", category: "Festive")
    ]
    
    var filteredStickers: [StickerItem] {
        if selectedCategory == "All" {
            return stickers
        }
        return stickers.filter { $0.category == selectedCategory }
    }
    
    let columns = [
        GridItem(.adaptive(minimum: 75), spacing: 16)
    ]
    
    public var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Category Pills
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(categories, id: \.self) { cat in
                            Button(action: { selectedCategory = cat }) {
                                Text(cat)
                                    .font(AppTypography.caption)
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 8)
                                    .background(selectedCategory == cat ? AppTheme.brightViolet : AppTheme.surfaceElevated)
                                    .cornerRadius(20)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 12)
                }
                .background(AppTheme.surfaceDark)
                
                // Sticker Grid
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(filteredStickers) { sticker in
                            Button(action: {
                                viewModel.addStickerLayer(symbol: sticker.symbol, category: sticker.category)
                                dismiss()
                            }) {
                                VStack(spacing: 6) {
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 16)
                                            .fill(AppTheme.surfaceElevated)
                                            .frame(height: 75)
                                        Image(systemName: sticker.symbol)
                                            .font(.system(size: 32))
                                            .foregroundColor(AppTheme.hotPink)
                                    }
                                    Text(sticker.name)
                                        .font(AppTypography.caption)
                                        .foregroundColor(AppTheme.textSecondary)
                                        .lineLimit(1)
                                }
                            }
                        }
                    }
                    .padding()
                }
                .background(AppTheme.backgroundDark)
            }
            .navigationTitle("Sticker Library")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
            }
        }
    }
}
