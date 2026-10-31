//
//  AVTBackgroundModifier.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 31.10.26.
//


import SwiftUI

struct AVTBackgroundModifier: ViewModifier {

    func body(content: Content) -> some View {
        content
            .background {
                AVTTheme.backgroundGradient
                    .ignoresSafeArea()
            }
    }
}

extension View {

    func avtBackground() -> some View {
        modifier(AVTBackgroundModifier())
    }
}
