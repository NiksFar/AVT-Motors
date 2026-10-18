//
//  OEMSparePartsAPIRepository.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//

import Foundation

struct OEMSparePartsAPIRepository: OEMSparePartsRepository {

    func searchByOEM(oemNumber: String) async throws -> [OEMArticle] {

        var components = URLComponents()
        components.scheme = "https"
        components.host = "auto-parts-catalog.apiprofile.com"
        components.path = "/api/articles-oem/search-by-article-oem-no"

        components.queryItems = [
            URLQueryItem(name: "langId", value: "1"),
            URLQueryItem(name: "articleOemNo", value: oemNumber)
        ]

        guard let url = components.url else {
            throw HTTPError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue(
            "application/json",
            forHTTPHeaderField: "Accept"
        )
        request.setValue(
            APIKey.apiKey,
            forHTTPHeaderField: "x-apiprofile-key"
        )

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw HTTPError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw HTTPError.httpStatusCode(httpResponse.statusCode)
        }

        do {
            let articles = try JSONDecoder().decode(OEMSparePartsResponse.self, from: data)
            return articles.articles
        } catch {
            
            throw HTTPError.decodingFailed
            
        }
    }
}
