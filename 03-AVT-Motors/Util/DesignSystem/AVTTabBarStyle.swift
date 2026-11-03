//
//  AVTTabBarStyle.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 03.11.26.
//

import SwiftUI

struct AVTTabBarStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .toolbarBackground(AVTTheme.cardColor, for: .tabBar)
            .toolbarBackground(.visible, for: .tabBar)
    }
}

extension View {
    func avtTabBarStyle() -> some View {
        modifier(AVTTabBarStyle())
    }
}
