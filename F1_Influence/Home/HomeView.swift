//
//  HomeView.swift
//  F1_Influence
//
//  Created by Rahul Dev Nayak on 14/09/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack{
            BottomView()
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(ThemeViewModel())
}
