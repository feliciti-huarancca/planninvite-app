//
//  EventDetailView.swift
//  Planninvite
//
//  Created by CWIOnRamp on 3/24/25.
//

import SwiftUI

struct EventDetailView: View {
    var event: Event
    //@State var selectedTab: Int?
    //@State var showTabs: Bool
    
    var body: some View {
        //Text(event.name)
        NavigationStack {
            ZStack {
                BackgroundView()
                
                VStack (alignment: .leading){
                    NavigationLink(destination: GuestsView(event: event)) {
                        Image(systemName: "person.2.circle.fill")
                        Text("Guests")
                    }
                    
                    NavigationLink(destination: TodoListView()) {
                        Image(systemName: "pencil.and.list.clipboard")
                        Text("Todo List")
                    }
                    
                    NavigationLink(destination: SendInvitationView()) {
                        Image(systemName: "paperplane.circle.fill")
                        Text("Send Me")
                    }
                    Spacer()
                }
                .padding()
                //.navigationTitle(event.name)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        Text(event.name)
                            .font(.title2)
                            .bold()
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(.white)
            }
        }
        
    }
}

#Preview {
    EventDetailView(event: Event(name: "Feliciti Party", date: Date.now, guests: [
        Guest(name: "Alejandra Lee", phoneNumber: "2082964908", email: "ale@gmail.com", isCohost: true, invitation: Invitation(status: .accepted)),
        Guest(name: "Leonardo Negron", phoneNumber: "2082964908", email: "leo@gmail.com", isCohost: false, invitation: Invitation.init(status: .pending))]))
}
