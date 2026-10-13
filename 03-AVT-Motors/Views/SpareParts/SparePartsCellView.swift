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
        HStack(spacing: 16) {
            
            if let imageURL = URL(string: article.s3image ?? ""),
               article.s3image != nil {
                AsyncImage(url: imageURL) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFit()
                        
                    case .empty:
                        ProgressView()
                        
                    case .failure:
                        Image(systemName: "photo")
                            .font(.largeTitle)
                            .foregroundStyle(.secondary)
                        
                    @unknown default:
                        Image(systemName: "photo")
                            .font(.largeTitle)
                            .foregroundStyle(.secondary)
                    }
                }
                .frame(width: 90, height: 90)
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                
            } else {
                Image(systemName: "photo")
                    .font(.largeTitle)
                    .foregroundStyle(.secondary)
                    .frame(width: 90, height: 90)
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(article.articleProductName)
                    .font(.headline)
                
                Text("Artikelnummer: \(article.articleNo)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                Text(article.supplierName)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Spacer(minLength: 0)
            
        }
        .padding(12)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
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
}
