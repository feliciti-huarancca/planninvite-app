//
//  GuestCardView.swift
//  Planninvite
//
//  Created by CWIOnRamp on 3/31/25.
//

import SwiftUI

struct GuestCardView: View {
    var guest: Guest
    
    var body: some View {
        HStack {
            ZStack(alignment: .topTrailing) {
                Image(systemName: "photo.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50, height: 50)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                
                if guest.isCohost {
                    Image(systemName: "crown.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 15, height: 15)
                        .padding(4)
                        .background(Color.black)
                        .clipShape(Circle())
                        .foregroundColor(.yellow)
                        .padding(-2)
                }
            }
            
            VStack(alignment: .leading) {
                Text(guest.name)
                    .font(.headline)
                
                Text(guest.invitation.status.rawValue)
                    .font(.system(size: 10))
                    .bold()
                    .padding(4)
                    .background {
                        RoundedRectangle(cornerRadius: 12)
                            .foregroundStyle(.green)
                            .opacity(0.5)
                    }
            }
            .padding()
            
            Spacer()
            
            //Image(systemName: "ellipsis")
                //.padding()
            NavigationLink(destination: GuestDetailView(guest: guest)) {
                Image(systemName: "chevron.right")
                    .padding()
            }
            
        }
        .padding(.horizontal, 10)
        .background(.black.opacity(0.25), in: RoundedRectangle(cornerRadius: 20))
        .foregroundStyle(.white)
        .padding(.horizontal)
    }
}

#Preview {
    GuestCardView(guest: Guest(name: "Feliciano", phoneNumber: "2098263263", email: "Feliciano@gmail.com", isCohost: true, invitation: Invitation(status: .pending)))
}
