//
//  ServiceProgressViewStyle.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 06.10.26.
//

import SwiftUI

struct ServiceProgressViewStyle: ProgressViewStyle {
    
    func makeBody(configuration: Configuration) -> some View {
        GeometryReader { geometry in
            let progress = min(max(configuration.fractionCompleted ?? 0, 0), 1)
            
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 8)
                    .fill(.gray.opacity(0.2))
                
                RoundedRectangle(cornerRadius: 8)
                    .fill(progressColor(for: progress))
                    .frame(
                        width: geometry.size.width * progress
                    )
            }
        }
        .frame(height: 12)
    }
    
    private func progressColor(for progress: Double) -> Color {
        switch progress {
        case 0..<0.5:
            return .green
        case 0.5..<0.8:
            return .yellow
        case 0.8..<0.9:
            return .orange
        default:
            return .red
        }
    }
}
