//
//  DashboardViewModel.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 06.10.26.
//

import Foundation
import SwiftData
import Observation
import UIKit

@Observable
class DashboardViewModel {
    
    private let context: ModelContext
    
    init(context: ModelContext) {
        self.context = context
    }
    
    func addVehicle(carBrand: String,
                    model: String,
                    year: Int,
                    vin: String,
                    licensePlate: String,
                    currentMileage: Int,
                    serviceInterval: Int,
                    photoData: Data?
    )
    {
        
        let vehicle = Vehicle(carBrand: carBrand, model: model, year: year, vin: vin, licensePlate: licensePlate, currentMileage: currentMileage, serviceInterval: serviceInterval, photoData: photoData)
        context.insert(vehicle)
        do  {
            try context.save()
        } catch {
            print("Fahrzeug konnte nicht hinzugefügt werden: \(error.localizedDescription)")
        }
    }
    
    func updateVehicle(vehicle: Vehicle,
                    carBrand: String,
                    model: String,
                    year: Int,
                    vin: String,
                    licensePlate: String,
                    currentMileage: Int,
                    serviceInterval: Int,
                    photoData: Data?
    ) {
        vehicle.carBrand = carBrand
        vehicle.model = model
        vehicle.year = year
        vehicle.vin = vin
        vehicle.licensePlate = licensePlate
        vehicle.currentMileage = currentMileage
        vehicle.serviceInterval = serviceInterval
        vehicle.photoData = photoData
        
        do  {
            try context.save()
        } catch {
            print("Fahrzeug konnte nicht bearbeitet werden: \(error.localizedDescription)")
        }
    }
    
    func deleteVehicle(vehicle: Vehicle) {
        context.delete(vehicle)
        do {
            try context.save()
        } catch {
            print(error.localizedDescription)
        }
    }
    
}
