//
//  OEMSparePartsViewModel.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//

import Foundation
import Observation

@Observable
class OEMSparePartsViewModel {

    private let repository: OEMSparePartsRepository

    var articles: [OEMArticle] = []
    var isLoading = false
    var hasSearched = false
    var errorMessage: String? = nil

    init(repository: OEMSparePartsRepository) {
        self.repository = repository
    }

    func searchSpareParts(oemNumber: String) async {
        let trimmedOEMNumber = oemNumber.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !trimmedOEMNumber.isEmpty else {
            articles = []
            errorMessage = "Bitte gib eine OEM-Nummer ein."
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
            let result = try await repository.searchByOEM(
                oemNumber: trimmedOEMNumber
            )
            articles = result
        } catch let error as HTTPError {
            errorMessage = error.message
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
