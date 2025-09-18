//
//  DisplayModeModel.swift
//  F1_Influence
//
//  Created by Rahul Dev Nayak on 18/09/25.
//

import SwiftUI

enum ThemeModel: String, CaseIterable {
    case system = "System"
    case darkMode = "Dark"
    case lightMode = "Light"
    
    var colorScheme: ColorScheme? {
        switch self {
        case .system:
            return nil
        case .darkMode:
            return .dark
        case .lightMode:
            return .light
        }
    }
}
