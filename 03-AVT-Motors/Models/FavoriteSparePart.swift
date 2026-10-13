//
//  FavoriteSparePart.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//

import Foundation
import SwiftData

@Model
class FavoriteSparePart: SparePartDisplayable {

    @Attribute(.unique)
    var articleId: Int

    var articleNo: String
    var articleProductName: String
    var supplierName: String
    var s3image: String?
    var manufacturerName: String?

    init(article: any SparePartDisplayable) {
        self.articleId = article.articleId
        self.articleNo = article.articleNo
        self.articleProductName = article.articleProductName
        self.supplierName = article.supplierName
        self.s3image = article.s3image
        self.manufacturerName = article.manufacturerName
    }
}
