//
//  Color_Extension.swift
//  F1_Influence
//
//  Created by Rahul Dev Nayak on 14/09/25.
//

import SwiftUI

extension Color {
    static func rgba(_ red: Double, _ green: Double, _ blue: Double, _ alpha: Double = 1.0) -> Color {
        return Color(
            red: red / 255.0,
            green: green / 255.0,
            blue: blue / 255.0,
            opacity: alpha
        )
    }
}
