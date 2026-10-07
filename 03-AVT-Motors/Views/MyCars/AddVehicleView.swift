//
//  AddVehicleView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 06.10.26.
//

import SwiftUI
import SwiftData
import PhotosUI

struct AddVehicleView: View {
    
    @Environment(\.dismiss) private var dismiss
    
    let vehicle: Vehicle?
    let viewModel: MyCarsViewModel
    
    @State private var carBrand: String
    @State private var model: String
    @State private var year: String
    @State private var vin: String
    @State private var licensePlate: String
    @State private var currentMileage: Int
    @State private var serviceInterval: Int
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var photoData: Data?
    
    init(vehicle: Vehicle? = nil, viewModel: MyCarsViewModel) {
        self.vehicle = vehicle
        self.viewModel = viewModel
        
        _carBrand = State(initialValue: vehicle?.carBrand ?? "")
        _model = State(initialValue: vehicle?.model ?? "")
        _year = State(initialValue: vehicle.map { String($0.year) } ?? "2026")
        _vin = State(initialValue: vehicle?.vin ?? "")
        _licensePlate = State(initialValue: vehicle?.licensePlate ?? "")
        _currentMileage = State(initialValue: vehicle?.currentMileage ?? 0)
        _serviceInterval = State(initialValue: vehicle?.serviceInterval ?? 15000)
        _photoData = State(initialValue: vehicle?.photoData)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                
                Section("Foto") {
                    PhotosPicker(
                        selection: $selectedPhoto,
                        matching: .images
                    ) {
                        HStack {
                            Image(systemName: "photo")
                            Text("Foto auswählen")
                        }
                    }
                    
                    if let photoData,
                       let uiImage = UIImage(data: photoData) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(height: 180)
                            .frame(maxWidth: .infinity)
                            .clipShape(
                                RoundedRectangle(cornerRadius: 12)
                            )
                    }
                }
                
                Section("Fahrzeug") {
                    TextField("Marke", text: $carBrand)
                    
                    TextField("Modell", text: $model)
                    
                    TextField("Baujahr", text: $year)
                        .keyboardType(.numberPad)
                    
                    TextField("VIN", text: $vin)
                        .textInputAutocapitalization(.characters)
                    
                    TextField("Kennzeichen", text: $licensePlate)
                        .textInputAutocapitalization(.characters)
                }
                
                Section("Service") {
                    TextField(
                        "Aktueller Kilometerstand",
                        value: $currentMileage,
                        format: .number
                    )
                    .keyboardType(.numberPad)
                    
                    TextField(
                        "Serviceintervall",
                        value: $serviceInterval,
                        format: .number
                    )
                    .keyboardType(.numberPad)
                }
                
                Section {
                    Button(vehicle == nil ? "Hinzufügen" : "Speichern") {
                        
                        if let vehicle {
                            viewModel.updateVehicle(
                                vehicle: vehicle,
                                carBrand: carBrand,
                                model: model,
                                year: Int(year) ?? 0,
                                vin: vin,
                                licensePlate: licensePlate,
                                currentMileage: currentMileage,
                                serviceInterval: serviceInterval,
                                photoData: photoData
                            )
                        } else {
                            viewModel.addVehicle(
                                carBrand: carBrand,
                                model: model,
                                year: Int(year) ?? 0,
                                vin: vin,
                                licensePlate: licensePlate,
                                currentMileage: currentMileage,
                                serviceInterval: serviceInterval,
                                photoData: photoData
                            )
                        }
                        
                        dismiss()
                    }
                    .foregroundStyle(.blue)
                    
                    Button("Abbrechen") {
                        dismiss()
                    }
                    .foregroundStyle(.red)
                }
            }
            .navigationTitle(
                vehicle == nil
                ? "Fahrzeug hinzufügen"
                : "Fahrzeug bearbeiten"
            )
            .navigationBarTitleDisplayMode(.inline)
            .onChange(of: selectedPhoto) {
                Task {
                    photoData = try? await selectedPhoto?
                        .loadTransferable(type: Data.self)
                }
            }
        }
    }
}

#Preview {
    let container = try! ModelContainer(
        for: Vehicle.self,
        ServiceRecord.self,
        configurations: ModelConfiguration(
            isStoredInMemoryOnly: true
        )
    )
    
    AddVehicleView(
        viewModel: MyCarsViewModel(
            context: container.mainContext
        )
    )
}
