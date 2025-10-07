//
//  Status.swift
//  Planninvite
//
//  Created by CWIOnRamp on 4/11/25.
//

import Foundation

enum InvitationStatus: String, CaseIterable, Identifiable, Codable {
    var id: String { self.rawValue }
    case pending
    case accepted
    case declined
}
