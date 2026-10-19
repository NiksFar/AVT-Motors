//
//  VehicleDetailView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 07.10.26.
//

import SwiftUI
import SwiftData

struct VehicleDetailView: View {
    
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @State private var showEditView = false
    @State private var showDeleteConfirmation = false
    let vehicle: Vehicle
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // MARK: - Vehicle Header
                
                VStack(spacing: 16) {
                    if let photoData = vehicle.photoData,
                       let uiImage = UIImage(data: photoData) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(height: 220)
                            .frame(maxWidth: .infinity)
                            .clipShape(
                                RoundedRectangle(cornerRadius: 20)
                            )
                    } else {
                        Image(systemName: "car.fill")
                            .font(.system(size: 60))
                            .foregroundStyle(.black)
                            .frame(maxWidth: .infinity)
                            .frame(height: 220)
                            .background(.yellow)
                            .clipShape(
                                RoundedRectangle(cornerRadius: 20)
                            )
                    }
                    
                    VStack(spacing: 4) {
                        Text("\(vehicle.carBrand) \(vehicle.model)")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Text(
                            String(vehicle.year)
                            + " • "
                            + vehicle.licensePlate
                        )
                        .foregroundStyle(.secondary)
                    }
                }
                .padding()
                .background(.background.secondary)
                .clipShape(
                    RoundedRectangle(cornerRadius: 20)
                )
                
                
                // MARK: - Vehicle Information
                
                VStack(alignment: .leading, spacing: 16) {
                    Text("Fahrzeuginformationen")
                        .font(.headline)
                    
                    DetailRow(
                        title: "Baujahr",
                        value: String(vehicle.year)
                    )
                    
                    DetailRow(
                        title: "Kennzeichen",
                        value: vehicle.licensePlate
                    )
                    
                    DetailRow(
                        title: "VIN",
                        value: vehicle.vin
                    )
                    
                    DetailRow(
                        title: "Kilometerstand",
                        value: "\(vehicle.currentMileage) km"
                    )
                }
                .padding()
                .background(.background.secondary)
                .clipShape(
                    RoundedRectangle(cornerRadius: 20)
                )
                
                
                // MARK: - Service
                
                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        Text("Service")
                            .font(.headline)
                        
                        Spacer()
                        
                        Text(vehicle.serviceStatus.rawValue)
                            .font(.subheadline)
                            .fontWeight(.medium)
                    }
                    
                    DetailRow(
                        title: "Nächster Service",
                        value: "\(vehicle.nextServiceMileage) km"
                    )
                    
                    DetailRow(
                        title: "Verbleibend",
                        value: "\(vehicle.remainingMileage) km"
                    )
                    
                    ProgressView(value: vehicle.serviceProgress)
                        .progressViewStyle(ServiceProgressViewStyle())
                }
                .padding()
                .background(.background.secondary)
                .clipShape(
                    RoundedRectangle(cornerRadius: 20)
                )
            }
            .padding()
        }
        .navigationTitle("Fahrzeug")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem {
                Menu {
                    Button("Bearbeiten") {
                        showEditView = true
                    }
                    
                    Button("Fahrzeug löschen", role: .destructive) {
                        showDeleteConfirmation = true
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                }
            }
        }
        .sheet(isPresented: $showEditView) {
            AddVehicleView(
                vehicle: vehicle,
                viewModel: MyCarsViewModel(context: context)
            )
        }
        .alert(
            "Fahrzeug löschen?",
            isPresented: $showDeleteConfirmation
        ) {
            Button("Abbrechen", role: .cancel) {
            }

            Button("Löschen", role: .destructive) {
                let viewModel = MyCarsViewModel(context: context)
                viewModel.deleteVehicle(vehicle: vehicle)
                dismiss()
            }
        } message: {
            Text("Möchtest du dieses Fahrzeug wirklich löschen?")
        }
    }
}


#Preview {
    VehicleDetailView(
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
