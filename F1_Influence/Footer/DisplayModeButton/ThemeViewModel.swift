//
//  ThemeModeViewModel.swift
//  F1_Influence
//
//  Created by Rahul Dev Nayak on 18/09/25.
//

import SwiftUI
import Combine

class ThemeViewModel: ObservableObject {
    @Published var selectedTheme: ThemeModel {
        didSet {
            UserDefaults.standard.set(selectedTheme.rawValue, forKey: "selectedTheme")
        }
    }
    
    init() {
        let savedTheme = UserDefaults.standard.string(forKey: "selectedTheme") ?? ThemeModel.system.rawValue
        self.selectedTheme = ThemeModel(rawValue: savedTheme) ?? .system
    }
    
    func selectTheme(_ theme: ThemeModel) {
        selectedTheme = theme
    }
    
    var displayText: String {
        return "Display Mode - \(selectedTheme.rawValue)"
    }
}
