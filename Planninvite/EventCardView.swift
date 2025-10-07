//
//  EventsView.swift
//  Planninvite
//
//  Created by CWIOnRamp on 3/11/25.
//

import SwiftUI

struct EventCardView: View {
    var event: Event
    //let eventName: String
    //let eventDate: Date

    var body: some View {
        
        var formattedEventDate: String {
            let formatDate = DateFormatter()
            formatDate.dateFormat = "EEE M/d h:mm a"
            return formatDate.string(from: event.date)
        }
        HStack {
            Image(systemName: "photo.circle.fill")
                .resizable()
                .frame(width: 100, height: 100)
            
            VStack(alignment: .leading) {
                Text(event.name)
                    .font(.headline)
                
                Text(formattedEventDate)
                    .font(.system(size: 10))
                    .bold()
                    .padding(4)
                    .background {
                        RoundedRectangle(cornerRadius: 12)
                            .foregroundStyle(.yellow)
                            .opacity(0.8)
                    }
                
            }
            .padding()
            
            Spacer()
        }
        .padding()
        .background(.black.opacity(0.25), in: RoundedRectangle(cornerRadius: 15))
        .foregroundStyle(.white)
        .padding(.horizontal)
        
    }
    
}

#Preview {
    EventCardView(event: Event(name: "Elisa's Meeting", date: Date.now))
    
    //EventsView(eventName: "Feliciti's Birthday", eventDate: "March 22, 2025")
}
