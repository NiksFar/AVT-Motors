//
//  OEMArticle.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//

import Foundation

struct OEMArticle: Codable, Identifiable, SparePartDisplayable {
    var id: Int { articleId }

    let articleId: Int
    let articleSearchNo: String
    let articleNo: String
    let articleProductName: String
    let manufacturerId: Int
    let manufacturerName: String?
    let supplierId: Int
    let supplierName: String
    let articleMediaType: String?
    let articleMediaFileName: String?
    let s3image: String?
    
}
