//
//  PartnerCardView.swift
//  F1_Influence
//
//  Created by Rahul Dev Nayak on 14/09/25.
//

import SwiftUI

struct PartnerCardView: View {
    let partner : Partner
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Image(partner.imageName)
                .resizable()
                .scaledToFit()
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding(.horizontal,18)
                .cornerRadius(16)
            
            VStack(alignment:.leading, spacing: 0){
                Text(partner.description)
                    .foregroundStyle(Color("textColor"))
                HStack{
                    Button{
                        openWebsite(partner.url)
                    }label: {
                        Text(partner.writing)
                            .foregroundStyle(Color.rgba(237,17,49,1))
                            .underline()
                            .multilineTextAlignment(.leading)
                    }
                        
                    Spacer()
                }
            }
            .font(.system(size: 16, weight: .regular))
            .padding(18)
            .multilineTextAlignment(.leading)
        }
    }
    
    private func openWebsite(_ url: String) {
        if let url = URL(string: url) {
            UIApplication.shared.open(url)
        }
    }
}

#Preview {
    PartnerCardView(partner: Partner(imageName: "032", description: "Aramco is a global integrated energy and chemicals company. We are driven by the core belief that energy is opportunity. From producing approximately one in every eight barrels of the world’s oil supply to developing new energy technologies, our global team is dedicated to creating impact in all that we do. We focus on making our resources more dependable, more sustainable and more useful. This helps promote stability and long-term growth around the world. ",writing: "visit here",url: "https://www.aramco.com"))
}
