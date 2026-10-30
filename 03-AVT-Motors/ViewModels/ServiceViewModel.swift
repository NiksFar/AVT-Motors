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
    
    private var slotsListener: ListenerRegistration?
    private var bookingsListener: ListenerRegistration?
    
    var slots: [ServiceSlot] = []
    var bookings: [ServiceBooking] = []
    
    private let repository: ServiceRepository
    
    init(repository: ServiceRepository) {
        self.repository = repository
    }
    
    func observeSlots() {
        slotsListener?.remove()
        slotsListener = repository.observeAvailableSlots { result in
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
        slotsListener?.remove()
        slotsListener = nil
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
    
    func bookSlot(_ booking: ServiceBooking) async throws {
        try await repository.bookSlot(booking)
    }
    
    func deleteSlot(id: String) async {
        do {
            try await repository.deleteSlot(id: id)
        } catch {
            print("Fehler beim Löschen des Slots: \(error.localizedDescription)")
        }
    }
    
    func observeBookings() {
        bookingsListener?.remove()

        guard let userId = FirebaseManager.shared.userId else {
            bookings = []
            return
        }

        bookingsListener = repository.observeUserBookings(userId: userId) { result in
            switch result {
            case .success(let bookings):
                Task { @MainActor in
                    self.bookings = bookings
                }

            case .failure(let error):
                print("Fehler beim Laden der Buchungen: \(error.localizedDescription)")
            }
        }
    }
    
    func stopObservingBookings() {
        bookingsListener?.remove()
        bookingsListener = nil
    }
    
}
