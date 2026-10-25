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
    @State private var authViewModel = AuthViewModel()
    @State private var selection = 0
    
    var body: some View {
        
        TabView(selection: $selection) {
            
            Tab("Übersicht",systemImage: "chart.bar.xaxis", value: 0) {
                DashboardView()
            }
            
            Tab("Fahrzeuge",systemImage: "car.fill", value: 1) {
                MyCarsView()
            }
            
            Tab("Ersatzteile",systemImage: "gearshape.2.fill", value: 2) {
                SparePartsView()
            }
            
            Tab("Service", systemImage: "wrench.and.screwdriver.fill", value: 3) {
                if authViewModel.isAuthenticated {
                    Text("Service")
                } else {
                    LoginView(authViewModel: authViewModel)
                }
            }
            
            Tab("Einstellungen",systemImage: "gearshape.fill", value: 4) {
                SettingsView(authViewModel: authViewModel)
            }
            
        }
        
    }
}

#Preview {
    ContentView()
}
