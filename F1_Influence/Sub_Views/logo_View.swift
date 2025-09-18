//
//  logo_View.swift
//  F1_Influence
//
//  Created by Rahul Dev Nayak on 14/09/25.
//


import SwiftUI

struct LogoButtonView: View {
    let logos: [(String,String)]
    var body: some View {
        let columns = [GridItem(.adaptive(minimum: 80),alignment: .top)]
        LazyVGrid(columns: columns, spacing: 20) {
            ForEach(logos, id: \.0) { name, url in
                Image(name)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 70, height: 70)
                    .background(Color.clear)
                    .cornerRadius(10)
                    .onTapGesture {
                        openWebsite(url)
                    }
            }
        }
        .ignoresSafeArea(edges: .horizontal)
    }
    private func openWebsite(_ url: String) {
        if let url = URL(string: url) {
            UIApplication.shared.open(url)
        }
    }
}

#Preview {
    LogoButtonView(logos: [("8",""),("Amex",""),("AWS GLOBAL",""),("las vegas",""),("puma","")])
}
