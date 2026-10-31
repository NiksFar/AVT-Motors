//
//  AVTTheme.swift
//  03-AVT-Motors
//
//  Created by Mykyta on 31.10.26.
//

import SwiftUI

enum AVTTheme {

    // MARK: - Colors

    static let accentColor = Color(
        red: 0.24,
        green: 0.82,
        blue: 0.88
    )

    static let cardColor = Color(
        red: 0.07,
        green: 0.17,
        blue: 0.25
    )

    static let backgroundTop = Color(
        red: 0.04,
        green: 0.12,
        blue: 0.22
    )

    static let backgroundMiddle = Color(
        red: 0.07,
        green: 0.21,
        blue: 0.33
    )

    static let backgroundBottom = Color(
        red: 0.03,
        green: 0.09,
        blue: 0.17
    )

    // MARK: - Gradients

    static let backgroundGradient = LinearGradient(
        colors: [
            backgroundTop,
            backgroundMiddle,
            backgroundBottom
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    // MARK: - Layout

    static let cardCornerRadius: CGFloat = 22
    static let buttonCornerRadius: CGFloat = 16
}
