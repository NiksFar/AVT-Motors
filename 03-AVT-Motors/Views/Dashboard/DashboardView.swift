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
    @State private var dashboardViewModel: DashboardViewModel
    
    init(context: ModelContext) {
        _dashboardViewModel = State(
            initialValue: DashboardViewModel(context: context)
        )
    }
    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    let container = try! ModelContainer(
        for: Vehicle.self, ServiceRecord.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )

    DashboardView(context: container.mainContext)
        .modelContainer(container)
}
