//
//  DashboardView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 05.10.26.
//

import SwiftUI
import SwiftData

struct DashboardView: View {
   
    @Query private var vehicles: [Vehicle]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 10) {
                    
                    let  serviceAutos = vehicles.filter { vehicle in
                        vehicle.serviceProgress > 0.5
                    }
                    if serviceAutos.isEmpty {
                        VStack(spacing: 12) {
                                Image(systemName: "wrench.and.screwdriver.fill")
                                    .font(.system(size: 40))
                                    .foregroundStyle(.secondary)

                                Text("Kein anstehender Service")
                                    .font(.headline)

                                Text("Aktuell steht bei keinem Fahrzeug ein Service an.")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                    .multilineTextAlignment(.center)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 60)
                    } else {
                        
                        ForEach(serviceAutos) { vehicle in
                            CarCellView(vehicle: vehicle)
                        }
                    }
                }
                
            }
            .navigationTitle("Serviceübersicht")
        }
    }
}

#Preview {
    let container = try! ModelContainer(
        for: Vehicle.self, ServiceRecord.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )

    DashboardView()
        .modelContainer(container)
}
