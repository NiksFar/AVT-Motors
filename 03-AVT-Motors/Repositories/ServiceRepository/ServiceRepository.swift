//
//  ServiceRepository.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 19.10.26.
//

import Foundation

protocol ServiceRepository {
    
    func fetchAvailableSlots() async throws -> [ServiceSlot]
    
    func createSlot(_ slot: ServiceSlot) async throws

    func deleteSlot(id: String) async throws
    
}
