//
//  Vehicle.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 05.10.26.
//

import SwiftData
import Foundation

@Model
final class Vehicle {
    var id: UUID
    var carBrand: String
    var model: String
    var year: Int
    var vin: String
    var licensePlate: String
    var currentMileage: Int
    var serviceInterval: Int
    var photoData: Data?
    
    @Relationship(deleteRule: .cascade, inverse: \ServiceRecord.vehicle)
    var serviceRecords: [ServiceRecord]
    
    
    
    var lastServiceMileage: Int {
        serviceRecords
            .map { $0.scheduledMileage }
            .max() ?? 0
    }
    
    var nextServiceMileage: Int {
        if lastServiceMileage == 0 {
            if currentMileage % serviceInterval == 0 {
                return currentMileage
            } else {
                return (currentMileage / serviceInterval + 1) * serviceInterval
            }
        } else {
            return (lastServiceMileage / serviceInterval + 1) * serviceInterval
        }
    }
    
    var remainingMileage: Int {
        nextServiceMileage - currentMileage
    }
    
    var serviceCycleStartMileage: Int {
        if lastServiceMileage > 0 {
            return lastServiceMileage
        } else {
            return (currentMileage / serviceInterval) * serviceInterval
        }
    }
    
    var serviceStatus: ServiceStatus {
        if remainingMileage < 0 {
            return .overdue
        }
        
        switch remainingMileage {
        case ...100:
            return .required
        case 101...250:
            return .soon
        case 251...500:
            return .approaching
        default:
            return .normal
        }
    }
    
    var serviceProgress: Double {
        Double(currentMileage - serviceCycleStartMileage) / Double(serviceInterval)
    }
    
    init(
        id: UUID = UUID(),
        carBrand: String,
        model: String,
        year: Int,
        vin: String,
        licensePlate: String,
        currentMileage: Int,
        serviceInterval: Int,
        photoData: Data? = nil,
        serviceRecords: [ServiceRecord] = []
    ) {
        self.id = id
        self.carBrand = carBrand
        self.model = model
        self.year = year
        self.vin = vin
        self.licensePlate = licensePlate
        self.currentMileage = currentMileage
        self.serviceInterval = serviceInterval
        self.photoData = photoData
        self.serviceRecords = serviceRecords
    }
}

