//
//  Article.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//

import Foundation

struct ArticleResponse: Codable {
    
    var articleNo: String
    var countArticles: Int
    var articles: [Article]
    
}

struct Article: Codable, Identifiable, SparePartDisplayable {
    var id: Int { articleId }
    var articleId: Int
    var articleNo: String
    var articleProductName: String
    var supplierName: String
    var supplierId: Int
    var articleMediaType: String
    var articleMediaFileName: String?
    var s3image: String?
}

extension Article {
    var manufacturerName: String? {
        nil
    }
}
