//
//  ContentView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 01.10.26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    @Environment(\.modelContext) private var context
    @State private var selection = 0
    
    var body: some View {
        
        TabView(selection: $selection) {
            
            Tab("Übersicht",systemImage: "chart.bar.xaxis", value: 0) {
                DashboardView(context: context)
            }
            
            Tab("Fahrzeuge",systemImage: "car.fill", value: 1) {
                Text("My Autos")
            }
            
            Tab("Ersatzteile",systemImage: "gearshape.2.fill", value: 2) {
                Text("Spare Parts")
            }
            
            Tab("Service",systemImage: "wrench.and.screwdriver.fill", value: 3) {
                Text("Service")
            }
            
            Tab("Kontakt",systemImage: "phone.fill", value: 4) {
                Text("Contacts")
            }
            
            Tab("Einstellungen",systemImage: "gearshape.fill", value: 5) {
                Text("Settings")
            }
            
        }
        
    }
}

#Preview {
    ContentView()
}
