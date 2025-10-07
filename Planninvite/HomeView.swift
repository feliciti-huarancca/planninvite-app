//
//  HomeView.swift
//  Planninvite
//
//  Created by CWIOnRamp on 3/31/25.
//

import SwiftUI
import SwiftData

let backgroundGradient = LinearGradient(colors: [Color.teal, Color.indigo], startPoint: .topLeading, endPoint: .bottomTrailing)

struct HomeView: View {
    @Query private var events: [Event]
    @Environment(\.modelContext) private var context
    //@Binding var showTabs: Bool
    
    var body: some View {
        
        NavigationStack {
            ZStack {
                BackgroundView()
                
                VStack {
                    HStack {
                        Image(systemName: "balloon.2.fill")
                            .imageScale(.large)
                            .foregroundStyle(.indigo)
                        Text("Planninvite")
                            .font(.largeTitle)
                            .bold()
                            .foregroundStyle(.indigo.opacity(0.85))
                    }
                    
                    Text("My Events")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity ,alignment: .leading)
                        .padding(.leading)
                        .foregroundStyle(.white.opacity(0.9))
                    
                    ScrollView {
                        ForEach(events, id:\.name) { event in
                            NavigationLink(destination: EventDetailView(event: event)) {
                                EventCardView(event: event)
                            }
                        }
                        .task {
                            context.insert(Event(name: "Feliciti Party", date: Date.now, guests: [
                                Guest(name: "Alejandra Lee", phoneNumber: "2082964908", email: "ale@gmail.com", isCohost: false, invitation: Invitation(status: .accepted)),
                                Guest(name: "Leonardo Negron", phoneNumber: "2082964908", email: "leo@gmail.com", isCohost: false, invitation: Invitation.init(status: .pending))]))
                        }
                    }
                    Spacer()
                    
                    NavigationLink(destination: CreateEventView()) {
                        Label("Create an event", systemImage: "plus.circle.fill")
                            .foregroundStyle(.white)
                            .bold()
                    }
                }
            }
        }
    }
}

#Preview {
    HomeView()
        .modelContainer(for: Event.self, inMemory: true)
}
