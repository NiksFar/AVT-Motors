//
//  OEMSparePartsRepository.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 12.10.26.
//

protocol OEMSparePartsRepository {
    
    func searchByOEM(oemNumber: String) async throws -> [OEMArticle]
    
}
