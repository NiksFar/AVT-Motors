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
            
            Group {
                Tab("Übersicht",systemImage: "chart.bar.xaxis", value: 0) {
                    DashboardView()
                        .avtTabBarStyle()
                }
                
                Tab("Fahrzeuge",systemImage: "car.fill", value: 1) {
                    MyCarsView()
                        .avtTabBarStyle()
                }
                
                Tab("Ersatzteile",systemImage: "gearshape.2.fill", value: 2) {
                    SparePartsView()
                        .avtTabBarStyle()
                }
                
                Tab("Service", systemImage: "wrench.and.screwdriver.fill", value: 3) {
                    Group {
                        if authViewModel.isAuthenticated {
                            ServiceView()
                        } else {
                            LoginView(authViewModel: authViewModel)
                        }
                    }
                    .avtTabBarStyle()
                }
                
                Tab("Einstellungen",systemImage: "gearshape.fill", value: 4) {
                    SettingsView(authViewModel: authViewModel)
                        .avtTabBarStyle()
                }
            }
        }
        .tint(AVTTheme.accentColor)
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
