//
//  AppLogoView.swift
//  F1_Influence
//
//  Created by Rahul Dev Nayak on 18/09/25.
//

import SwiftUI
import UIKit

struct AppLogoView: View {
    let name : String
    var body: some View {
        Button{
            openWebsite(for: name.lowercased())
        }label: {
            Image(name)
                .resizable()
                .scaledToFit()
                .frame(width: (name == "x" || name == "yt") ? 40 : 30)
                .frame(height: (name == "x" || name == "yt") ? 40 : 30)
                .foregroundStyle(Color("textColor"))
        }
    }
    
    private func openWebsite(for name: String) {
        let urlString : String
        switch name {
        case "fb": urlString = "https://www.facebook.com/Formula1"
        case "ig": urlString = "https://www.instagram.com/f1"
        case "x": urlString = "https://twitter.com/f1"
        case "yt": urlString = "https://www.youtube.com/F1"
        default: urlString = ""
        }
        if let url = URL(string: urlString) {
            UIApplication.shared.open(url)
        }
    }
}

#Preview {
    AppLogoView(name: "fb")
}
