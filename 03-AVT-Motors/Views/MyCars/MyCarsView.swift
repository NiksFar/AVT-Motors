//
//  MyCarsView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 06.10.26.
//

import SwiftUI
import SwiftData

struct MyCarsView: View {
    
    @Environment(\.modelContext) private var context
    @Query private var vehicles: [Vehicle]
    @State private var showAddCarView = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 10) {
                    ForEach(vehicles) { vehicle in
                        CarCellView(vehicle: vehicle)
                    }
                }
            }
            .navigationTitle("Fahrzeuge")
            .toolbar {
                ToolbarItem {
                    Button {
                        showAddCarView = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddCarView) {
                AddVehicleView(
                    viewModel: MyCarsViewModel(context: context)
                )
            }
        }
    }
}

#Preview {
    MyCarsView()
}
