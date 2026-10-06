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
    let viewModel: MyCarsViewModel
    
    @State private var carBrand = ""
    @State private var model = ""
    @State private var year = "2026"
    @State private var vin = ""
    @State private var licensePlate = ""
    @State private var currentMileage = 0
    @State private var serviceInterval = 15000
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var photoData: Data?
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Foto") {
                    PhotosPicker(selection: $selectedPhoto, matching: .images) {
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
                            .clipShape(RoundedRectangle(cornerRadius: 12))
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
                    Button("Hinzufügen") {
                        viewModel.addVehicle(carBrand: carBrand,
                                             model: model,
                                             year: Int(year) ?? 0,
                                             vin: vin,
                                             licensePlate: licensePlate,
                                             currentMileage: currentMileage,
                                             serviceInterval: serviceInterval,
                                             photoData: photoData)
                        dismiss()
                    }
                    .foregroundStyle(.blue)

                    Button("Abbrechen") {
                        dismiss()
                    }
                    .foregroundStyle(.red)
                }
            }
            .navigationTitle("Fahrzeug hinzufügen")
            .navigationBarTitleDisplayMode(.inline)
            
            .onChange(of: selectedPhoto) {
                Task {
                    photoData = try? await selectedPhoto?.loadTransferable(type: Data.self)
                }
            }
        }
    }
}

#Preview {
    let container = try! ModelContainer(
        for: Vehicle.self, ServiceRecord.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )

    AddVehicleView(
        viewModel: MyCarsViewModel(context: container.mainContext)
    )
}
