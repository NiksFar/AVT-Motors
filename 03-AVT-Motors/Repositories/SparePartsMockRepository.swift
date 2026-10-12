//
//  SparePartsMockRepository.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//

import Foundation

struct SparePartsMockRepository: SparePartsRepository {

    func searchByArticleNo(articleNo: String) async throws -> ArticleResponse {
        let articles = [
            Article(
                articleId: 6159438,
                articleNo: "C 2029",
                articleProductName: "Luftfilter",
                supplierName: "MANN-FILTER",
                supplierId: 4,
                articleMediaType: "JPG",
                articleMediaFileName: nil,
                s3image: "https://placehold.co/200x200.png"
            ),
            Article(
                articleId: 976428,
                articleNo: "11-0488",
                articleProductName: "Stoßdämpfer",
                supplierName: "MAXGEAR",
                supplierId: 403,
                articleMediaType: "JPEG",
                articleMediaFileName: nil,
                s3image: nil
            )
        ]

        let filteredArticles = articles.filter {
            $0.articleNo.localizedCaseInsensitiveContains(articleNo.trimmingCharacters(in: .whitespacesAndNewlines))
        }

        return ArticleResponse(
            articleNo: articleNo,
            countArticles: filteredArticles.count,
            articles: filteredArticles
        )
    }
}
