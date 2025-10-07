//
//  BackgroundView.swift
//  Planninvite
//
//  Created by CWIOnRamp on 4/6/25.
//

import SwiftUI

struct BackgroundView: View {
    var body: some View {
        LinearGradient(colors: [Color.teal, Color.indigo, Color.black], startPoint: .topLeading, endPoint: .bottomTrailing)
            .opacity(0.8)
            .ignoresSafeArea()
    }
}

#Preview {
    BackgroundView()
}
