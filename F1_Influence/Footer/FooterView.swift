//
//  FooterView.swift
//  F1_Influence
//
//  Created by Rahul Dev Nayak on 14/09/25.
//

import SwiftUI

struct FooterView: View {
    @EnvironmentObject var themeViewModel: ThemeViewModel
    var body: some View {
        ScrollView {
            VStack(alignment:.leading,spacing: 0){
                // Naming
                HStack {
                    Text("DOWNLOAD THE OFFICIAL F1 APP")
                        .font(.system(size: 38, weight: .heavy))
                        .foregroundStyle(Color("textColor"))
                    
                    Spacer()
                }
                .padding(.all, 20)
                .padding(.bottom,-6)
                
                //App & play store
                HStack{
                    returnImage("app_store")
                    returnImage("play_store")
                    Spacer()
                }
                
                // schedule amd others
                VStack(alignment: .leading,spacing: 14){
                    Text("Schedule")
                    
                    Text("Drivers")
                    
                    Text("News")
                    
                    Text("Teams")
                    
                    Text("Fantasy & Gaming")
                    
                    Text("Cookie Policy")
                    // more button
                    More_button()
                    // f1 logo
                    F1LogoView()
                        .padding(.trailing,18)
                    // app logo
                    HStack(spacing:20){
                        AppLogoView(name: "fb")
                        AppLogoView(name: "x")
                        AppLogoView(name: "ig")
                        AppLogoView(name: "yt")
                    }
                    // changing the background 
                    DisplayModeButton(viewModel: themeViewModel)
                        .padding(.top,18)
                    
                    lastLine()
                        .padding(.vertical,20)
                        .padding(.bottom,20)
                }
                .font(.system(size: 18, weight: .bold))
                .padding(.leading,18)
            }
            .background{
                Rectangle()
                    .fill(Color("reverseColor"))
                    .frame(width: UIScreen.main.bounds.width)
            }
            .ignoresSafeArea(edges: .bottom)
        }
        .scrollIndicators(.hidden)
    }
    
    func returnImage(_ name: String) -> some View {
        Image(name)
            .resizable()
            .scaledToFit()
            .frame(width: UIScreen.main.bounds.width / 3.5)
            .padding(8)
            .background(Color.black)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.white, lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .padding()
    }
    
    func lastLine() -> some View {
        HStack(alignment: .top,spacing: 4){
            Image(systemName: "c.circle")
                .resizable()
                .scaledToFit()
                .frame(width: 10, height: 10)
                .padding(.top,2)
            
            Text("2003-2025 Formula One World Championship Limited")
                .font(.system(size: 12,weight: .semibold))
        }
        
    }
}

#Preview {
    FooterView()
        .environmentObject(ThemeViewModel())
}
