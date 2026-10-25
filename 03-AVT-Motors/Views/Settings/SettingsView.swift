//
//  SettingsView.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 25.10.26.
//

import SwiftUI

struct SettingsView: View {
    
    @Bindable var authViewModel: AuthViewModel
    
    var body: some View {
        VStack {
            if authViewModel.isAuthenticated {
                Button {
                    authViewModel.signOut()
                } label: {
                    Text("Abmelden")
                }
                .buttonStyle(.borderedProminent)
                
            }
        }
    }
}

#Preview {
    SettingsView(authViewModel: AuthViewModel())
}
