//
//  AVT_MotorsApp.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 01.10.26.
//

import SwiftUI
import SwiftData
import FirebaseCore

@main
struct AVT_MotorsApp: App {
    
    init() {
        FirebaseConfiguration.shared.setLoggerLevel(.min)
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Vehicle.self,
                              ServiceRecord.self,
                              FavoriteSparePart.self
                             ])
    }
}
