//
//  BottomView.swift
//  F1_Influence
//
//  Created by Rahul Dev Nayak on 14/09/25.
//

import SwiftUI

struct BottomView: View {
    @State private var path = NavigationPath()
    @State private var isAnimating = false
    @State private var animationProgress: CGFloat = 0
    @State private var textSize: CGSize = .zero
    
    var body: some View {
        NavigationStack(path: $path){
            ScrollView {
                VStack(spacing:0){
                    // TOP Rectangle
                    ZStack{
                        Rectangle()
                            .fill(Color.rgba(28,28,37,255))
                        VStack{
                            HStack(alignment:.center){
                                Text("OUR PARTNERS")
                                    .foregroundStyle(Color.white)
                                    .font(.system(size: 30, weight: .heavy))
                                    .bold()
                                Spacer()
                                Button {
                                    startAnimationAndNavigate()
                                } label: {
                                    VStack(spacing: 4) {
                                        Text("View All")
                                            .foregroundStyle(Color.white)
                                            .font(.system(size: 18, weight: .medium))
                                            .padding(.bottom, 6)
                                            .background(
                                                GeometryReader { geometry in
                                                    Color.clear
                                                        .onAppear {
                                                            textSize = geometry.size
                                                        }
                                                }
                                            )
                                        Rectangle()
                                            .fill(Color.red)
                                            .frame(width: textSize.width, height: 2)
                                            .scaleEffect(x: animationProgress, y: 1, anchor: .leading)
                                            .animation(.easeInOut(duration: 1.0), value: animationProgress)
                                    }
                                }
                                .disabled(isAnimating)
                                
                            }
                            .padding(.horizontal,10)
                            .padding(.top,30)
                            .padding(.bottom,20)
                            LogoButtonView(logos: [("1", numberToString(1)),
                                                   ("2", numberToString(2)),
                                                   ("3", numberToString(3)),
                                                   ("4", numberToString(4)),
                                                   ("5", numberToString(5)),
                                                   ("6", numberToString(6)),
                                                   ("7", numberToString(7)),
                                                   ("8", numberToString(8)),
                                                   ("9", numberToString(9)),
                                                   ("10", numberToString(10)),
                                                   ("11", numberToString(11))])
                        }
                        
                    }
                    .frame(width: UIScreen.main.bounds.width,height: 380)
                    // Middle Rectangle
                    ZStack{
                        Rectangle()
                            .fill(Color.rgba(48,48,55,255))
                        LogoButtonView(logos: [("12", numberToString(12)),
                                               ("13", numberToString(13)),
                                               ("14", numberToString(14)),
                                               ("15", numberToString(15)),
                                               ("16", numberToString(16)),
                                               ("17", numberToString(17)),
                                               ("18", numberToString(18)),
                                               ("19", numberToString(19)),
                                               ("20", numberToString(20)),
                                               ("21", numberToString(21)),
                                               ("22", numberToString(22)),
                                               ("23", numberToString(23)),
                                               ("24", numberToString(24)),
                                               ("25", numberToString(25))])
                    }
                    .frame(width: UIScreen.main.bounds.width,height: 400)
                    // Bottom Rectangle
                    ZStack{
                        Rectangle()
                            .fill(Color.rgba(71,70,77,255))
                        LogoButtonView(logos: [("26", numberToString(26)),
                                               ("27", numberToString(27)),
                                               ("28", numberToString(28)),
                                               ("29", numberToString(29)),
                                               ("30", numberToString(30))])
                    }
                    .frame(width: UIScreen.main.bounds.width,height: 250)
                    
                    FooterView()
                }
            }
            .scrollIndicators(.hidden)
            .ignoresSafeArea(edges: .bottom)
            .navigationDestination(for: String.self) { destination in
                if destination == "Partner_view" {
                    Partners_View()
                }
            }
        }
        
    }
    
    private func startAnimationAndNavigate() {
        isAnimating = true
        
        withAnimation(.easeInOut(duration: 1.0)) {
            animationProgress = 1.0
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            path.append("Partner_view")
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                isAnimating = false
                animationProgress = 0
            }
        }
    }
    private func numberToString(_ number : Int) -> String {
        switch number {
        case 1: return "https://www.lvmh.com/en"
        case 2: return "https://www.https://www.pirelli.com/tyres/"
        case 3: return "https://www.aramco.com/"
        case 4: return "https://www.heineken.com/in/en/home/"
        case 5: return "https://aws.amazon.com/sports/f1/"
        case 6: return "http://lenovo.com/in/en/"
        case 7: return "https://inmotion.dhl/en/formula-1?utm_content=DHL-F1&utm_source=f1&utm_medium=website&utm_campaign=DHL-F1"
        case 8: return "https://www.qatarairways.com/en-in/homepage.html"
        case 9: return "https://www.msccruises.com/int"
        case 10: return "https://crypto.com/"
        case 11: return "https://www.salesforce.com/campaign/formula1/?d=7013y000002RO1gAAG&utm_source=formula1&utm_medium=referral&utm_campaign=us_c360aw&utm_content=formula1-salesforce-logo_7013y000002RO1gAAG"
        case 12: return "https://in.louisvuitton.com/eng-in/homepage"
        case 13: return "https://www.tagheuer.com/in/en/"
        case 14: return "https://www.lvmh.com/en/our-maisons/wines-spirits"
        case 15: return "https://www.americanexpress.com/en-in/"
        case 16: return "https://www.santander.com/en/home"
        case 17: return "https://www.allwyn.com/"
        case 18: return "https://www.globant.com/"
        case 19: return "https://www.visitlasvegas.com/"
        case 20: return "https://www.paramountplus.com/intl/"
        case 21: return "https://www.barillagroup.com/en/"
        case 22: return "https://www.liqui-moly.com/en/in/"
        case 23: return "https://www.nestle.com/brands/chocolate-confectionery/kitkat"
        case 24: return "https://www.pwc.com/us/en.html"
        case 25: return "https://www.pepsico.com/"
        case 26: return "https://eu.puma.com/de/en/sports/motorsport?utm_source=PP&utm_pricing=OTH&utm_medium=BM&utm_campaign=BM_All_PP_OTH_OTH_BRD_Motorsport_SS23_Formula1_F1-Website_NA_NA&utm_budget=global"
        case 27: return "https://www.tatacommunications.com/sports/powering-f1"
        case 28: return "https://www.aggreko.com/en-gb/sectors/events"
        case 29: return "https://bbs-japan.co.jp/en/"
        case 30: return "https://www.arcosdorados.com/"
        default: return ""
        }
    }
}

#Preview {
    BottomView()
        .environmentObject(ThemeViewModel())
}

