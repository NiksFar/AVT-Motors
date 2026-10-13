//
//  SparePartDisplayable.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//

import Foundation

protocol SparePartDisplayable {
    
    var articleId: Int { get }
    var articleNo: String { get }
    var articleProductName: String { get }
    var supplierName: String { get }
    var s3image: String? { get }
    var manufacturerName: String? { get }
}


