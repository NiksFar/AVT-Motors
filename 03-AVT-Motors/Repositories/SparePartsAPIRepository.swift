//
//  SparePartsAPIRepository.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//

import Foundation

struct SparePartsAPIRepository: SparePartsRepository {

    func searchByArticleNo(articleNo: String) async throws -> ArticleResponse {
        var components = URLComponents()
        components.scheme = "https"
        components.host = "auto-parts-catalog.apiprofile.com"
        components.path = "/api/articles/search-by-article-no"

        components.queryItems = [
            URLQueryItem(name: "langId", value: "1"),
            URLQueryItem(name: "articleNo", value: articleNo)
        ]

        guard let url = components.url else {
            throw HTTPError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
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
            return try JSONDecoder().decode(ArticleResponse.self, from: data)
        } catch {
            throw HTTPError.decodingFailed
        }
    }
}

