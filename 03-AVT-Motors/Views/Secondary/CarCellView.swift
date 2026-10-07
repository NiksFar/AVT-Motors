//
//  CarCellView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 05.10.26.
//

import SwiftUI

struct CarCellView: View {
    
    var vehicle: Vehicle
    
    var body: some View {
        
        NavigationLink {
                    VehicleDetailView(vehicle: vehicle)
        } label: {
            
            HStack(alignment: .center, spacing: 12) {
                
                if let photoData = vehicle.photoData,
                   let uiImage = UIImage(data: photoData) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 62, height: 62)
                        .clipShape(Circle())
                } else {
                    Image(systemName: "car.fill")
                        .font(.title2)
                        .foregroundStyle(.black)
                        .frame(width: 62, height: 62)
                        .background(.yellow)
                        .clipShape(Circle())
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text("\(vehicle.carBrand) \(vehicle.model)")
                            .font(.headline)
                        
                        Text(String(vehicle.year))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Aktueller Kilometerstand")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            
                            Text("\(vehicle.currentMileage) km")
                                .font(.subheadline)
                        }
                        
                        Spacer()
                        
                        VStack(alignment: .trailing, spacing: 2) {
                            Text("Nächster Service")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            
                            Text("\(vehicle.nextServiceMileage) km")
                                .font(.subheadline)
                        }
                    }
                    
                    ProgressView(value: vehicle.serviceProgress)
                        .progressViewStyle(ServiceProgressViewStyle())
                    
                    HStack {
                        Text(vehicle.serviceStatus.rawValue)
                            .font(.subheadline)
                            .fontWeight(.regular)
                        
                        Spacer()
                        
                        Text("\(vehicle.remainingMileage) km verbleibend")
                            .font(.subheadline)
                            .fontWeight(.regular)
                    }
                }
            }
            .padding(5)
            .background(.background.secondary)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .padding(10)
            
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    CarCellView(
        vehicle: Vehicle(
            carBrand: "Mercedes-Benz",
            model: "Actros",
            year: 2019,
            vin: "WDB9634031L123456",
            licensePlate: "B-AV 1234",
            currentMileage: 44900,
            serviceInterval: 15000
        )
    )
}
