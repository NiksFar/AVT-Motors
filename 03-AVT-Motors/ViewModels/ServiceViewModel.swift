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
    
    func bookSlot(_ booking: ServiceBooking) async throws {
        try await repository.bookSlot(booking)
    }
    
    func cancelBooking(_ booking: ServiceBooking) async throws {
        try await repository.cancelBooking(booking)
    }
    
    func observeBookings() {
        bookingsListener?.remove()
        bookingsListener = nil
        bookings = []

        guard let userId = FirebaseManager.shared.userId else {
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
