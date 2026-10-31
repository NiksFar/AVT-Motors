//
//  AVTCardModifier.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 31.10.26.
//


import SwiftUI

struct AVTCardModifier: ViewModifier {

    func body(content: Content) -> some View {
        content
            .background(
                AVTTheme.cardColor,
                in: RoundedRectangle(
                    cornerRadius: AVTTheme.cardCornerRadius
                )
            )
    }
}

extension View {

    func avtCardStyle() -> some View {
        modifier(AVTCardModifier())
    }
}
