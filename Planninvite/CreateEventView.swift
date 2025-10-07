//
//  CreateEventView.swift
//  Planninvite
//
//  Created by CWIOnRamp on 3/24/25.
//

import SwiftUI
import SwiftData

struct CreateEventView: View {
    
    @Query private var events: [Event]
    @Environment(\.modelContext) private var context
    
    @State private var eventName = ""
    @State private var eventDate = Date()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Event Name", text: $eventName)
                    
                    DatePicker("Set a date", selection: $eventDate, in: Date.now...Date.distantFuture, displayedComponents: [.date, .hourAndMinute])
                }
                
                Section() {
                    Button(action: {
                        let newEvent = Event(name: eventName, date: eventDate)
                        context.insert(newEvent)
                        dismiss()
                    }) {
                        HStack {
                            Text("Let's party!")
                            Image(systemName: "party.popper")
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .foregroundColor(.white)
                    .background(.tint)
                    .cornerRadius(10)
                    .bold()
                }
                .listRowBackground(Color.clear)
                
            }
            .navigationTitle("New Event")
            .navigationBarBackButtonHidden(true)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    //@Previewable @State var sampleEvent: [Event] = [
      //  Event(name: "Sample", date: Date())
    //]
    CreateEventView()
        .modelContainer(for: Event.self, inMemory: true)
}
