//
//  FirebaseServiceRepository.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 24.10.26.
//

import Foundation
import FirebaseFirestore

struct FirebaseServiceRepository: ServiceRepository {
    
    private let database = FirebaseManager.shared.database
    
    func observeAvailableSlots(onChange: @escaping (Result<[ServiceSlot], Error>) -> Void) -> ListenerRegistration {
        return database.collection("serviceSlots")
            .whereField("isAvailable", isEqualTo: true)
            .addSnapshotListener { snapshot, error in
                
                if let error {
                    onChange(.failure(error))
                    return
                }
                
                guard let snapshot else {
                    print("Fehler beim Abrufen der Slots")
                    return
                }
                
                do {
                    let slots = try snapshot.documents.map { document in
                        try document.data(as: ServiceSlot.self)
                    }
                    onChange(.success(slots))
                } catch {
                    onChange(.failure(error))
                }
            }
    }
    
    func createSlot(_ slot: ServiceSlot) async throws {
        let documentRef = database.collection("serviceSlots").document()
        let data = try Firestore.Encoder().encode(slot)
        try await documentRef.setData(data)
    }
    
    func deleteSlot(id: String) async throws {
        let documentRef = database.collection("serviceSlots").document(id)
        try await documentRef.delete()
    }
    
}
