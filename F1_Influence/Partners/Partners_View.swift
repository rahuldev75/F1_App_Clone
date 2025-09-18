//
//  Partners_View.swift
//  F1_Influence
//
//  Created by Rahul Dev Nayak on 14/09/25.
//

import SwiftUI

struct Partners_View: View {
    @Environment(\.presentationMode) var presentationMode
    var body: some View {
        ScrollView{
            HStack{
                Text("FORMULA 1\nPARTNERS")
                    .font(.system(size: 40, weight: .heavy))
                    .foregroundStyle(Color("textColor"))
                Spacer()
            }
            .padding(.leading,12)
            .padding(.top,10)
            
            
            VStack {
                name("global")
                stacking(g_partners)
                name("official")
                stacking(o_partners)
                name("regional")
                stacking(r_partners)
                name("official",true)
                stacking(o_providers)
                name("f1 esports official")
                stacking(f1_partners,false)
            }
            
        }
    }
    
    func name(_ name: String,_ isTrue: Bool = false ) -> some View {
        HStack {
            Text(name.uppercased() + (isTrue ? " PROVIDERS" :" PARTNERS"))
                .font(.system(size: 30, weight: .semibold))
                .foregroundStyle(Color("textColor"))
                .padding(.top,10)
                .padding(.horizontal,12)
                .kerning(5)
            
            Spacer()
        }
    }
    
    func stacking(_ name : [Partner], _ isPresent: Bool = true) -> some View {
        VStack{
            ForEach(name){ partner in
                PartnerCardView(partner: partner)
            }
            if isPresent {
                ZStack {
                    Rectangle()
                        .foregroundStyle(Color.gray.opacity(0.2))
                        .cornerRadius(8)
                        .padding(.horizontal,18)
                        .frame(height: 10)
                    Rectangle()
                        .foregroundStyle(Color.gray)
                        .padding(.horizontal,18)
                        .frame(height: 4)
                }
            }
        }
    }
    
    
}


#Preview {
    NavigationView {
        Partners_View()
    }
}
