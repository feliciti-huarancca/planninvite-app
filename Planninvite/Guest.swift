//
//  Guest.swift
//  Planninvite
//
//  Created by CWIOnRamp on 3/31/25.
//

import Foundation
import SwiftData

@Model
class Guest {
    var name: String
    var phoneNumber: String
    var email: String?
    var isCohost: Bool
    var invitation: Invitation
    
    init(name: String, phoneNumber: String, email: String, isCohost: Bool, invitation: Invitation) {
        self.name = name
        self.phoneNumber = phoneNumber
        self.email = email
        self.isCohost = isCohost
        self.invitation = invitation
    }
    
}
