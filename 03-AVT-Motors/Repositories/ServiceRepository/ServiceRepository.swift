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
    
    func bookSlot(_ booking: ServiceBooking) async throws
    
    func observeUserBookings(userId: String, onChange: @escaping (Result<[ServiceBooking], Error>) -> Void
    ) -> ListenerRegistration
    
    func cancelBooking(_ booking: ServiceBooking) async throws
    
}
