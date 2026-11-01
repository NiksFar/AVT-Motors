//
//  SparePartsCellView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//


import SwiftUI

struct SparePartsCellView: View {

    let article: any SparePartDisplayable

    var body: some View {
        HStack(spacing: 14) {

            // MARK: - Article Image

            articleImage

            // MARK: - Article Information

            VStack(alignment: .leading, spacing: 8) {

                Text(article.articleProductName)
                    .font(.headline)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.leading)

                Text("Art.-Nr.: \(article.articleNo)")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.7))

                Text(article.supplierName)
                    .font(.caption.weight(.medium))
                    .foregroundStyle(AVTTheme.accentColor)
            }

            Spacer(minLength: 0)

            Image(systemName: "chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(AVTTheme.accentColor)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .avtCardStyle()
        .contentShape(
            RoundedRectangle(cornerRadius: AVTTheme.cardCornerRadius)
        )
    }

    // MARK: - Article Image

    private var articleImage: some View {
        Group {
            if let imagePath = article.s3image,
               let imageURL = URL(string: imagePath) {

                AsyncImage(url: imageURL) { phase in
                    switch phase {

                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFit()
                            .padding(6)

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
        .frame(width: 84, height: 84)
        .background(
            AVTTheme.accentColor.opacity(0.10),
            in: RoundedRectangle(cornerRadius: 14)
        )
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    // MARK: - Image Placeholder

    private var imagePlaceholder: some View {
        Image(systemName: "shippingbox")
            .font(.system(size: 30))
            .foregroundStyle(AVTTheme.accentColor.opacity(0.7))
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    SparePartsCellView(
        article: Article(
            articleId: 6159438,
            articleNo: "C 2029",
            articleProductName: "Luftfilter",
            supplierName: "MANN-FILTER",
            supplierId: 4,
            articleMediaType: "JPG",
            articleMediaFileName: nil,
            s3image: "https://placehold.co/200x200.png"
        )
    )
    .padding(20)
    .avtBackground()
}

