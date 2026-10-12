//
//  SparePartsViewModel.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//

import Foundation
import Observation

@Observable
class SparePartsViewModel {

    private let repository: SparePartsRepository

    var articles: [Article] = []
    var isLoading = false
    var hasSearched = false
    var errorMessage: String? = nil

    init(repository: SparePartsRepository) {
        self.repository = repository
    }

    func searchSpareParts(articleNo: String) async {
        let trimmedArticleNo = articleNo.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !trimmedArticleNo.isEmpty else {
            articles = []
            errorMessage = "Bitte gib eine Artikelnummer ein."
            return
        }
        hasSearched = true
        isLoading = true
        errorMessage = nil
        articles = []

        defer {
            isLoading = false
        }

        do {
            let result = try await repository.searchByArticleNo(
                articleNo: trimmedArticleNo
            )
            print(result.articles.first?.s3image as Any)
            articles = result.articles
        } catch let error as HTTPError {
            errorMessage = error.message
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
