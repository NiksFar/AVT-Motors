//
//  ServiceRecord.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 05.10.26.
//

import SwiftData
import Foundation

@Model
final class ServiceRecord {
    var id: UUID
    var scheduledMileage: Int
    var actualMileage: Int
    var date: Date
    var serviceLocationType: ServiceLocationType
    var dealerName: String?
    
    var vehicle: Vehicle?

    init(
        id: UUID = UUID(),
        scheduledMileage: Int,
        actualMileage: Int,
        date: Date = Date(),
        serviceLocationType: ServiceLocationType,
        dealerName: String? = nil,
        vehicle: Vehicle? = nil
    ) {
        self.id = id
        self.scheduledMileage = scheduledMileage
        self.actualMileage = actualMileage
        self.date = date
        self.serviceLocationType = serviceLocationType
        self.dealerName = dealerName
        self.vehicle = vehicle
    }
}
