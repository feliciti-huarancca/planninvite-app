//
//  GuestDetailView.swift
//  Planninvite
//
//  Created by CWIOnRamp on 4/7/25.
//

import SwiftUI

struct GuestDetailView: View {
    var guest: Guest
    
    var body: some View {
        ZStack {
            BackgroundView()
            VStack() {
                Form {
                    Section(header: Text("Contact Information")
                        .foregroundStyle(.white)) {
                        Text(guest.name)
                        Text(guest.phoneNumber)
                        Text(guest.email!)
                        
                    }
                    
                    Section(header: Text("Notes")
                        .foregroundStyle(.white)) {
                        Text(guest.invitation.message ?? "")
                    }
                    Text("somethign")
                    
                }
                .scrollContentBackground(.hidden)
                .foregroundStyle(.black)
                .fixedSize()
                Text("Something else")
                HStack {
                    Button(action: {
                        
                    }) {
                        Image(systemName: "phone")
                    }
                    Button(action: {
                        
                    }) {
                        Image(systemName: "pencil")
                    }
                    Button(action: {
                        
                    }) {
                        Image(systemName: "trash")
                            .foregroundStyle(.red)
                    }
                    Spacer()
                }
                .padding()
                .foregroundStyle(.black)
                
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(guest.name)
                        .font(.title2)
                        .bold()
                }
            }
            .foregroundStyle(.white)
            
        }
    }
        
}

#Preview {
    GuestDetailView(guest: Guest(name: "Feliciti", phoneNumber: "2082961234", email: "felihuaran@gmail.com", isCohost: false, invitation: Invitation(status: .accepted)))
}
