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

    func bookSlot(_ booking: ServiceBooking) async throws {
        
        guard let userID = FirebaseManager.shared.userId else {
            throw NSError(
                domain: "BookingError",
                code: 2,
                userInfo: [ NSLocalizedDescriptionKey: "Benutzer ist nicht autorisiert." ]
            )
        }
        
        guard userID == booking.userId else {
            throw NSError(
                domain: "BookingError",
                code: 3,
                userInfo: [ NSLocalizedDescriptionKey: "Benutzer-ID stimmt nicht überein." ]
            )
        }
        
        let slotRef = database
            .collection("serviceSlots")
            .document(booking.slotId)

        let bookingRef = database
            .collection("serviceBookings")
            .document(booking.id)
        
        let bookingData = try Firestore.Encoder().encode(booking)
        
        _ = try await database.runTransaction { transaction, errorPointer in
            
            let slotDocument: DocumentSnapshot

            do {
                slotDocument = try transaction.getDocument(slotRef)
            } catch let error as NSError {
                errorPointer?.pointee = error
                return nil
            }
            
            guard slotDocument.data()?["isAvailable"] as? Bool == true else {
                let error = NSError(
                    domain: "BookingError",
                    code: 1,
                    userInfo: [
                        NSLocalizedDescriptionKey: "Dieser Termin ist nicht mehr verfügbar."
                    ]
                )
                errorPointer?.pointee = error
                return nil
            }
            
            guard let startTime = slotDocument.data()?["startTime"] as? Timestamp else {
                let error = NSError(
                    domain: "BookingError",
                    code: 4,
                    userInfo: [
                        NSLocalizedDescriptionKey: "Startzeit des Termins konnte nicht gelesen werden."
                    ]
                )
                errorPointer?.pointee = error
                return nil
            }
            guard startTime.dateValue() > Date() else {
                let error = NSError(
                    domain: "BookingError",
                    code: 4,
                    userInfo: [
                        NSLocalizedDescriptionKey: "Dieser Termin liegt in der Vergangenheit."
                    ]
                )
                errorPointer?.pointee = error
                return nil
            }
            
            transaction.updateData(
                [
                    "isAvailable": false,
                    "bookingId": booking.id
                ],
                forDocument: slotRef
            )
            transaction.setData(bookingData, forDocument: bookingRef)
            
            return true
        }
    }
    
    //
    func observeUserBookings(
        userId: String, onChange: @escaping (Result<[ServiceBooking], Error>) -> Void
    ) -> ListenerRegistration {

        return database.collection("serviceBookings")
            .whereField("userId", isEqualTo: userId)
            .addSnapshotListener { snapshot, error in

                if let error {
                    onChange(.failure(error))
                    return
                }

                guard let snapshot else {
                    return
                }

                do {
                    let bookings = try snapshot.documents.map { document in
                        try document.data(as: ServiceBooking.self)
                    }

                    onChange(.success(bookings))

                } catch {
                    onChange(.failure(error))
                }
            }
    }
    //
    
    func deleteSlot(id: String) async throws {
        let documentRef = database.collection("serviceSlots").document(id)
        try await documentRef.delete()
    }
    
}
