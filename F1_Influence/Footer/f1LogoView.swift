//
//  f1LogoView.swift
//  F1_Influence
//
//  Created by Rahul Dev Nayak on 18/09/25.
//

import SwiftUI

struct F1LogoView: View {
    var body: some View {
        HStack(spacing: 12) {
            Image("F1-Logo")
                .resizable()
                .scaledToFit()
                .frame(height: 40)

            VStack(spacing: 2) {
                trapezium_Shape()
                    .frame(height: 8)
                    .padding(.leading,39)
                trapezium_Shape()
                    .frame(height: 8)
                    .padding(.leading,30)
            }
            .foregroundStyle(Color.rgba(255, 24, 1))
        }
    }
}

struct trapezium_Shape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to:.zero)
        path.addLine(to: CGPoint(x: rect.maxX, y: 0))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: -8, y: 8))
        return path
    }
}

#Preview {
    F1LogoView()
}
