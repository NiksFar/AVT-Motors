//
//  ServiceView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 26.10.26.
//

import SwiftUI

struct ServiceView: View {
    
    @State private var viewModel = ServiceViewModel(
        repository: FirebaseServiceRepository()
    )
    
    var body: some View {
        
        NavigationStack {
            
            List {
                ForEach(viewModel.slots) { slot in
                    
                    Text(slot.startTime, format: .dateTime.day().month().hour().minute())
                    
                }
            }
            
        }
        .onAppear {
            viewModel.observeSlots()
        }
        .onDisappear {
            viewModel.stopObservingSlots()
        }
    }
}

#Preview {
    ServiceView()
}
