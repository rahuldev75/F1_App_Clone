//
//  DisplayModeButton.swift
//  F1_Influence
//
//  Created by Rahul Dev Nayak on 18/09/25.
//

import SwiftUI

struct DisplayModeButton: View {
    @ObservedObject var viewModel: ThemeViewModel
    @State private var isMenuOpen = false
    
    var body: some View {
        Menu {
            ForEach(ThemeModel.allCases, id: \.self) { theme in
                Button(action: {
                    viewModel.selectTheme(theme)
                    withAnimation(.easeInOut(duration: 0.2)) {
                        isMenuOpen = false
                    }
                }) {
                    HStack {
                        Text(theme.rawValue)
                        if viewModel.selectedTheme == theme {
                            Image(systemName: "checkmark")
                        }
                    }
                }
            }
        } label: {
            HStack(spacing: 12) {
                Text(viewModel.displayText)
                    .foregroundStyle(Color("textColor"))
                    .font(.system(size: 18, weight: .bold))
                
                Image(systemName: isMenuOpen ? "chevron.up" : "chevron.down")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.secondary)
                    .animation(.easeInOut(duration: 0.2), value: isMenuOpen)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(
                Capsule()
                    .fill(Color.secondary.opacity(0.1))
                    .overlay(
                        Capsule()
                            .stroke(Color("textColor"), lineWidth: 2)
                    )
            )
        }
        .onLongPressGesture(minimumDuration: 0, maximumDistance: .infinity, pressing: { pressing in
            withAnimation(.easeInOut(duration: 0.2)) {
                if pressing {
                    isMenuOpen = true
                }
            }
        }, perform: {})
    }
}

#Preview {
    DisplayModeButton(viewModel: ThemeViewModel())
}
