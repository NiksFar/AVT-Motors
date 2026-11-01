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
            VStack(alignment: .leading, spacing: 20) {

                // MARK: - Product Header

                productHeader

                // MARK: - Product Information

                productInformation
            }
            .padding(.horizontal, 20)
            .padding(.top, 24)
            .padding(.bottom, 36)
        }
        .scrollIndicators(.hidden)
        .avtBackground()
        .navigationTitle("Ersatzteil-Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    toggleFavorite()
                } label: {
                    Image(
                        systemName: isFavorite
                            ? "heart.fill"
                            : "heart"
                    )
                    .foregroundStyle(AVTTheme.accentColor)
                }
                .accessibilityLabel(
                    isFavorite
                        ? "Aus Favoriten entfernen"
                        : "Zu Favoriten hinzufügen"
                )
            }
        }
    }

    // MARK: - Product Header

    private var productHeader: some View {
        VStack(alignment: .leading, spacing: 16) {

            productImage

            VStack(alignment: .leading, spacing: 8) {

                Text(article.articleProductName)
                    .font(.title2.bold())
                    .foregroundStyle(.white)

                Text("Artikelnummer: \(article.articleNo)")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.6))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .avtCardStyle()
    }

    // MARK: - Product Image

    private var productImage: some View {
        Group {
            if let imageURL = article.s3image.flatMap(URL.init(string:)) {

                AsyncImage(url: imageURL) { phase in
                    switch phase {

                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFit()
                            .padding(16)

                    case .empty:
                        ProgressView()
                            .tint(AVTTheme.accentColor)

                    case .failure:
                        imagePlaceholder

                    @unknown default:
                        imagePlaceholder
                    }
                }

            } else {
                imagePlaceholder
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 240)
        .background(
            Color.white,
            in: RoundedRectangle(cornerRadius: 16)
        )
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    // MARK: - Image Placeholder

    private var imagePlaceholder: some View {
        Image(systemName: "shippingbox")
            .font(.system(size: 60))
            .foregroundStyle(AVTTheme.accentColor)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Product Information

    private var productInformation: some View {
        VStack(alignment: .leading, spacing: 16) {

            Label(
                "Produktinformationen",
                systemImage: "info.circle.fill"
            )
            .font(.headline)
            .foregroundStyle(AVTTheme.accentColor)

            if let manufacturerName = article.manufacturerName,
               !manufacturerName.trimmingCharacters(
                    in: .whitespacesAndNewlines
               ).isEmpty {

                detailRow(
                    title: "Originalhersteller",
                    value: manufacturerName,
                    icon: "checkmark.seal"
                )

                Divider()
                    .overlay(.white.opacity(0.12))
            }

            detailRow(
                title: "Lieferant",
                value: article.supplierName,
                icon: "building.2"
            )

            Divider()
                .overlay(.white.opacity(0.12))

            detailRow(
                title: "Artikel-ID",
                value: String(article.articleId),
                icon: "barcode"
            )
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .avtCardStyle()
    }

    // MARK: - Detail Row

    private func detailRow(
        title: String,
        value: String,
        icon: String
    ) -> some View {
        HStack(alignment: .center, spacing: 14) {

            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundStyle(AVTTheme.accentColor)
                .frame(width: 36, height: 36)
                .background(
                    AVTTheme.accentColor.opacity(0.12),
                    in: RoundedRectangle(cornerRadius: 10)
                )

            VStack(alignment: .leading, spacing: 5) {

                Text(title)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.6))

                Text(value)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.white)
            }

            Spacer(minLength: 0)
        }
    }

    // MARK: - Favorites

    private func toggleFavorite() {
        if let favorite = favorites.first(
            where: { $0.articleId == article.articleId }
        ) {
            modelContext.delete(favorite)
        } else {
            let favorite = FavoriteSparePart(article: article)
            modelContext.insert(favorite)
        }

        do {
            try modelContext.save()
        } catch {
            print(
                "Fehler beim Speichern der Favoriten: \(error.localizedDescription)"
            )
        }
    }
}

#Preview {
    let container = try! ModelContainer(
        for: FavoriteSparePart.self,
        configurations: ModelConfiguration(
            isStoredInMemoryOnly: true
        )
    )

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
    .modelContainer(container)
}

