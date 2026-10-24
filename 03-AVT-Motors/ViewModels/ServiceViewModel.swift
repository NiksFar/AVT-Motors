//
//  ServiceViewModel.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 24.10.26.
//

import Foundation
import Observation
import FirebaseFirestore

@Observable
class ServiceViewModel {
    
    private var listener: ListenerRegistration?
    
    var slots: [ServiceSlot] = []
    
    private let repository: ServiceRepository
    
    init(repository: ServiceRepository) {
        self.repository = repository
    }
    
    func observeSlots() {
        listener?.remove()
        listener = repository.observeAvailableSlots { result in
            switch result {
            case .success(let slots):
                Task { @MainActor in
                    self.slots = slots
                }
            case .failure(let error):
                print("Fehler beim Laden der Slots: \(error.localizedDescription)")
            }
        }
    }
    
    func stopObservingSlots() {
        listener?.remove()
        listener = nil
    }
    
    func createSlot(startTime: Date) async {
        let endTime = startTime.addingTimeInterval(
            TimeInterval(ServiceSlot.durationMins * 60)
        )
        let serviceSlot = ServiceSlot(startTime: startTime, endTime: endTime, isAvailable: true, createdAt: Date())
        
        do {
            try await repository.createSlot(serviceSlot)
        } catch {
            print("Fehler beim Erstellen des Slots: \(error.localizedDescription)")
        }
    }
    
    func deleteSlot(id: String) async {
        do {
            try await repository.deleteSlot(id: id)
        } catch {
            print("Fehler beim Löschen des Slots: \(error.localizedDescription)")
        }
    }
    
}
