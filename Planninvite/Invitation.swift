//
//  Invite.swift
//  Planninvite
//
//  Created by CWIOnRamp on 4/11/25.
//

import Foundation
import SwiftData

@Model
class Invitation {
    var status: InvitationStatus
    var message: String?
    
    init(status: InvitationStatus, message: String? = nil) {
        self.status = status
        self.message = message
    }
}
