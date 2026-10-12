//
//  OEMSparePartsMockRepository.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//

import Foundation

struct OEMSparePartsMockRepository: OEMSparePartsRepository {

    func searchByOEM(oemNumber: String) async throws -> [OEMArticle] {

        return [
            OEMArticle(
                articleId: 900001,
                articleSearchNo: oemNumber,
                articleNo: "11-0488",
                articleProductName: "Stoßdämpfer",
                manufacturerId: 5,
                manufacturerName: "AUDI",
                supplierId: 403,
                supplierName: "MAXGEAR",
                articleMediaType: "JPEG",
                articleMediaFileName: nil,
                s3image: nil
            ),

            OEMArticle(
                articleId: 900002,
                articleSearchNo: oemNumber,
                articleNo: "HU 719/7 x",
                articleProductName: "Ölfilter",
                manufacturerId: 10,
                manufacturerName: "MANN-FILTER",
                supplierId: 404,
                supplierName: "MANN-FILTER",
                articleMediaType: nil,
                articleMediaFileName: nil,
                s3image: nil
            ),

            OEMArticle(
                articleId: 900003,
                articleSearchNo: oemNumber,
                articleNo: "0986494567",
                articleProductName: "Bremsbelag",
                manufacturerId: 20,
                manufacturerName: "BOSCH",
                supplierId: 405,
                supplierName: "BOSCH",
                articleMediaType: nil,
                articleMediaFileName: nil,
                s3image: nil
            )
        ]
    }
}
