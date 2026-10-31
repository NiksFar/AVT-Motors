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
    
    func cancelBooking(_ booking: ServiceBooking) async throws {

        // MARK: - Authentication

        guard let userId = FirebaseManager.shared.userId,
              userId == booking.userId else {
            throw NSError(
                domain: "BookingError",
                code: 5,
                userInfo: [
                    NSLocalizedDescriptionKey:
                        "Benutzer ist nicht autorisiert."
                ]
            )
        }

        // MARK: - Document References

        let bookingRef = database
            .collection("serviceBookings")
            .document(booking.id)

        let slotRef = database
            .collection("serviceSlots")
            .document(booking.slotId)

        // MARK: - Transaction

        _ = try await database.runTransaction { transaction, errorPointer in

            let bookingDocument: DocumentSnapshot
            let slotDocument: DocumentSnapshot

            do {
                bookingDocument = try transaction.getDocument(bookingRef)
                slotDocument = try transaction.getDocument(slotRef)
            } catch let error as NSError {
                errorPointer?.pointee = error
                return nil
            }

            guard let bookingData = bookingDocument.data(),
                  let slotData = slotDocument.data() else {

                errorPointer?.pointee = NSError(
                    domain: "BookingError",
                    code: 6,
                    userInfo: [
                        NSLocalizedDescriptionKey:
                            "Die Buchung oder der Termin wurde nicht gefunden."
                    ]
                )
                return nil
            }

            // MARK: - Check Ownership and Status

            let status = bookingData["status"] as? String

            guard bookingData["userId"] as? String == userId,
                  bookingData["slotId"] as? String == booking.slotId,
                  status == BookingStatus.pending.rawValue ||
                  status == BookingStatus.confirmed.rawValue else {

                errorPointer?.pointee = NSError(
                    domain: "BookingError",
                    code: 7,
                    userInfo: [
                        NSLocalizedDescriptionKey:
                            "Diese Buchung kann nicht storniert werden."
                    ]
                )
                return nil
            }

            // MARK: - Check Slot

            guard slotData["isAvailable"] as? Bool == false,
                  slotData["bookingId"] as? String == booking.id,
                  let startTime = slotData["startTime"] as? Timestamp,
                  startTime.dateValue() > Date() else {

                errorPointer?.pointee = NSError(
                    domain: "BookingError",
                    code: 8,
                    userInfo: [
                        NSLocalizedDescriptionKey:
                            "Dieser Servicetermin kann nicht mehr storniert werden."
                    ]
                )
                return nil
            }

            // MARK: - Cancel Booking and Release Slot

            transaction.deleteDocument(bookingRef)

            transaction.updateData(
                [
                    "isAvailable": true,
                    "bookingId": FieldValue.delete()
                ],
                forDocument: slotRef
            )

            return true
        }
    }
    
}
