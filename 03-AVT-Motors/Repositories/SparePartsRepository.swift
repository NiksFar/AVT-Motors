//
//  SparePartsRepository.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//

protocol SparePartsRepository {
    
    func searchByArticleNo(articleNo: String) async throws -> ArticleResponse
    
}
