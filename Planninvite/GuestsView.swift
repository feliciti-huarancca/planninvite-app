//
//  GuestsView.swift
//  Planninvite
//
//  Created by CWIOnRamp on 3/30/25.
//

import SwiftUI

struct GuestsView: View {
    /*@State private var guests: [Guest] = [
        Guest(name: "Alejandra Lee", phoneNumber: "2082964908", email: "ale@gmail.com", isCohost: false, invitation: Invitation(status: .accepted)),
        Guest(name: "Leonardo Negron", phoneNumber: "2082964908", email: "leo@gmail.com", isCohost: false, invitation: Invitation.init(status: .pending))
    ]*/
    var event: Event
    
    var body: some View {
        NavigationStack {
            ZStack {
                BackgroundView()
                ScrollView {
                    if event.guests.isEmpty {
                        Text("No guests yet")
                            .italic()
                    } else {
                        ForEach(event.guests, id:\.name) { guest in
                            GuestCardView(guest: guest )
                        }
                    }
                }
                //.navigationTitle("Guest List")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        Text("Guest List")
                            .font(.title2)
                            .bold()
                            .foregroundStyle(.white)
                    }
                    ToolbarItem(placement: .navigationBarTrailing) {
                        NavigationLink(destination: CreateGuestView(event: event)) {
                            Image(systemName: "plus.circle")
                                //.font(.title2)
                                .foregroundStyle(.white)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    GuestsView(event: Event(name: "Feliciti party", date: Date.now, guests: [
        Guest(name: "Alejandra Lee", phoneNumber: "2082964908", email: "ale@gmail.com", isCohost: false, invitation: Invitation(status: .accepted)),
        Guest(name: "Leonardo Negron", phoneNumber: "2082964908", email: "leo@gmail.com", isCohost: false, invitation: Invitation.init(status: .pending))
    ]))
}
