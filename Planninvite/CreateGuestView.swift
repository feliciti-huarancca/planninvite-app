//
//  CreateGuestView.swift
//  Planninvite
//
//  Created by CWIOnRamp on 3/31/25.
//

import SwiftUI

struct CreateGuestView: View {
    //@Binding var guests: [Guest]
    @Bindable var event: Event
    @State private var guestName = ""
    @State private var guestPhoneNumber = ""
    @State private var guestEmail = ""
    @State private var guestCohost = false
    
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            Form {
                HStack {
                    Image(systemName: "person.fill.badge.plus")
                    Text("Add from contacts")
                }
                Section {
                    TextField("Name", text: $guestName)
                    TextField("Phone Number", text: $guestPhoneNumber)
                    TextField("Email", text: $guestEmail)
                    
                }
                
                Section() {
                    Button(action: {
                        let newGuest = Guest(name: guestName, phoneNumber: guestPhoneNumber, email: guestEmail, isCohost: guestCohost, invitation: Invitation.init(status: .pending))
                        event.guests.append(newGuest)
                        context.insert(newGuest)
                        dismiss()
                    }) {
                        HStack {
                            Text("Save")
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
            //.navigationTitle("New Guest")
            .navigationBarBackButtonHidden(true)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .principal) {
                    Text("New Guest")
                        .font(.title2)
                        .bold()
                        .foregroundStyle(.black)
                }
            }
        }
    }
}

#Preview {
    //CreateGuestView()
}
