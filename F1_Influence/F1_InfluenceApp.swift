//
//  F1_InfluenceApp.swift
//  F1_Influence
//
//  Created by Rahul Dev Nayak on 14/09/25.
//

import SwiftUI

@main
struct F1_InfluenceApp: App {
    @StateObject private var themeViewModel = ThemeViewModel()
    var body: some Scene {
        WindowGroup {
            HomeView()
                .environmentObject(themeViewModel)
                .preferredColorScheme(themeViewModel.selectedTheme.colorScheme)
        }
    }
}
