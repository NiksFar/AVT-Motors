//
//  ServiceBooking.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 19.10.26.
//
import Foundation

struct ServiceBooking: Identifiable, Codable {
    
    var id: String
    var slotId: String
    var startTime: Date?
    var userId: String

    var vehicleId: UUID
    var carBrand: String
    var carModel: String
    var vehicleYear: Int
    var vin: String
    var licensePlate: String

    var serviceType: ServiceType
    var comment: String?
    var status: BookingStatus
    var createdAt: Date
    
}
