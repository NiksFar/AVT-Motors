//
//  ServiceRepository.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 19.10.26.
//

import Foundation
import FirebaseFirestore

protocol ServiceRepository {
    
    func observeAvailableSlots(onChange: @escaping (Result<[ServiceSlot], Error>) -> Void) -> ListenerRegistration
    
    func createSlot(_ slot: ServiceSlot) async throws

    func deleteSlot(id: String) async throws
    
}
