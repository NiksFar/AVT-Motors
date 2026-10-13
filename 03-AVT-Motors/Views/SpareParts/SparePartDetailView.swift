//
//  SparePartDetailView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//

import SwiftUI
import SwiftData

struct SparePartDetailView: View {
    
    let article: any SparePartDisplayable
    @Environment(\.modelContext) private var modelContext
    @Query private var favorites: [FavoriteSparePart]
    private var isFavorite: Bool {
        favorites.contains { $0.articleId == article.articleId }
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                
                // MARK: - Product Image
                if let imageURL = article.s3image.flatMap(URL.init(string:)) {
                    AsyncImage(url: imageURL) { phase in
                        switch phase {
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFit()
                            
                        case .empty:
                            ProgressView()
                                .frame(maxWidth: .infinity)
                                .frame(height: 240)
                            
                        case .failure:
                            Image(systemName: "photo")
                                .font(.system(size: 60))
                                .foregroundStyle(.secondary)
                                .frame(maxWidth: .infinity)
                                .frame(height: 260)
                            
                        @unknown default:
                            Image(systemName: "photo")
                                .font(.system(size: 60))
                                .foregroundStyle(.secondary)
                                .frame(maxWidth: .infinity)
                                .frame(height: 260)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 260)
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                } else {
                    Image(systemName: "photo")
                        .font(.system(size: 60))
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity)
                        .frame(height: 260)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                }
                
                
                // MARK: - Product Information
                VStack(alignment: .leading, spacing: 8) {
                    Text(article.articleProductName)
                        .font(.largeTitle.bold())
                    
                    Text("Artikelnummer: \(article.articleNo)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                
                // MARK: - Manufacturer
                VStack(alignment: .leading, spacing: 16) {
                    Text("Produktinformationen")
                        .font(.title3.bold())
                    
                    if let manufacturerName = article.manufacturerName,
                       !manufacturerName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        detailRow(
                            title: "Originalhersteller",
                            value: manufacturerName,
                            icon: "checkmark.seal"
                        )
                        Divider()
                    }
                    
                    detailRow(
                        title: "Lieferant",
                        value: article.supplierName,
                        icon: "building.2"
                    )
                    
                    Divider()
                    
                    detailRow(
                        title: "Artikel-ID",
                        value: "\(article.articleId)",
                        icon: "barcode"
                    )
                    
                }
                .padding(16)
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 20))
            }
            .padding()
            
        }
        .navigationTitle("Ersatzteil-Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    toggleFavorite()
                } label: {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                }
            }
        }
    }
    
    private func toggleFavorite() {
        if let favorite = favorites.first(where: { $0.articleId == article.articleId }) {
            modelContext.delete(favorite)
        } else {
            let favorite = FavoriteSparePart(article: article)
            modelContext.insert(favorite)
        }
        do {
            try modelContext.save()
        } catch {
            print(error.localizedDescription)
            
        }
    }
    
    // MARK: - Detail Row
    private func detailRow(
        title: String,
        value: String,
        icon: String
    ) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(.secondary)
                .frame(width: 28)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
                Text(value)
                    .font(.body.weight(.medium))
            }
            
            Spacer()
                
        }
    }
    
}

#Preview {
    NavigationStack {
        SparePartDetailView(
            article: Article(
                articleId: 6159438,
                articleNo: "C 2029",
                articleProductName: "Luftfilter",
                supplierName: "MANN-FILTER",
                supplierId: 4,
                articleMediaType: "JPG",
                articleMediaFileName: nil,
                s3image: "https://placehold.co/400x400.png"
            )
        )
    }
}
