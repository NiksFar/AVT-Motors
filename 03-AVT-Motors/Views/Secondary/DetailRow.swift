//
//  DetailRow.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 08.10.26.
//

import SwiftUI

struct DetailRow: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text(title)
                .foregroundStyle(.secondary)
            
            Spacer()
            
            Text(value)
                .fontWeight(.medium)
                .multilineTextAlignment(.trailing)
        }
    }
}

#Preview {
    DetailRow(title: "VIN", value: "WDB9634031L123456")
}
