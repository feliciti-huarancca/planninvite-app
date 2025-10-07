//
//  Event.swift
//  Planninvite
//
//  Created by CWIOnRamp on 3/11/25.
//

import Foundation
import SwiftData

@Model
class Event {
    //let id = UUID()
    var name: String
    var date: Date
    var guests: [Guest] = []
    
    init(name: String, date: Date, guests: [Guest] = []) {
        self.name = name
        self.date = date
        self.guests = guests
    }
}
