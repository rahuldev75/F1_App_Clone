//
//  More_button.swift
//  F1_Influence
//
//  Created by Rahul Dev Nayak on 15/09/25.
//

import SwiftUI

struct More_button: View {
    @State private var showRectangle = false
    @State private var showRedLine = false
    @State private var animationWidth: CGFloat = 0
    let widthData = UIScreen.main.bounds.width
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack(spacing: 4) {
                Button {
                    handleButtonTap()
                } label: {
                    HStack(spacing: 2) {
                        Text("More")
                        Image(systemName: showRectangle ? "chevron.up" : "chevron.down")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 10, height: 10)
                    }
                    .foregroundColor(.primary)
                }
                .buttonStyle(PlainButtonStyle())
                Rectangle()
                    .fill(Color.red)
                    .frame(width: animationWidth, height: 2)
                    .opacity(showRedLine ? 1 : 0)
                    .animation(.easeInOut(duration: 0.3), value: showRedLine)
                    .animation(.easeInOut(duration: 0.3), value: animationWidth)
            }
            .frame(maxWidth: .infinity)
            .fixedSize(horizontal: true, vertical: false)
            VStack(spacing: 0) {
                if showRectangle {
                    VStack(alignment: .leading, spacing: 16) {
                        HStack(spacing: 42){
                            Text("Contacts")
                            Text("F1® TV Support")
                            Spacer()
                        }
                        HStack(spacing: 52){
                            Text("Privacy policy")
                            Text("Cookies Policy")
                        }
                        HStack(spacing: 42){
                            Text("Guidelines")
                            Text("Legal Notices")
                            Spacer()
                        }
                        HStack(spacing: 52){
                            Text("Code of Conduct")
                            Text("Anti-Bribery")
                        }
                        HStack(spacing: 42){
                            Text("Human Rights")
                            Text("Gender Pay Report")
                        }
                        HStack(spacing: 42){
                            Text("Terms of Use")
                            Text("Partners")
                        }
                        Text("F1® Fan Voice")
                        Text("Beyond The Grid - the F1® podcast")
                        HStack(spacing:42){
                            Text("F1® Corporate Site")
                            Text("Become an Affiliate")
                        }
                        Text("Official F1® Race Programme")
                        Text("Modern Slavery Statement")
                    }
                    .font(.system(size: 14, weight: .bold))
                    .padding()
                    .background(.thinMaterial)
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 18))
            .padding([.top,.trailing])
            .frame(maxWidth: .infinity)
            .animation(.easeInOut(duration: 0.3), value: showRectangle)
        }
    }
    
    private func handleButtonTap() {
        if !showRectangle {
            showRedLine = true
            withAnimation(.easeInOut(duration: 0.3)) {
                animationWidth = 50
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                withAnimation(.easeInOut(duration: 0.3)) {
                    showRectangle = true
                }
            }
        } else {
            withAnimation(.easeInOut(duration: 0.3)) {
                showRectangle = false
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                withAnimation(.easeOut(duration: 0.2)) {
                    showRedLine = false
                    animationWidth = 0
                }
            }
        }
    }
}
#Preview {
    More_button()
}
