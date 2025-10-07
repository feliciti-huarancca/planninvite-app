//
//  EventTabView.swift
//  Planninvite
//
//  Created by CWIOnRamp on 3/30/25.
//

import SwiftUI

struct EventTabView: View {
    @State var showTabs: Bool
    @State var selectedTab: Int? = nil
    
    var body: some View {
        if showTabs {
            TabView (selection: Binding(
                get: { selectedTab ?? 0},
                set: { selectedTab = $0 }
            )){
                if selectedTab != nil {
                    HomeView()
                        .tabItem {
                            Label("Home", systemImage: "house.fill")
                        }
                        .tag(0)
                }
                
                /*GuestsView()
                    .tabItem {
                        Label("Guests", systemImage: "person.2.fill")
                    }
                    .tag(1)
                */
                TodoListView()
                    .tabItem {
                        Label("Todo list", systemImage: "list.bullet.clipboard.fill")
                    }
                    .tag(2)
                SendInvitationView()
                    .tabItem {
                        Label("Send me!", systemImage: "paperplane.fill")
                    }
                    .tag(3)
                
                SettingsView()
                    .tabItem {
                        Label("Settings", systemImage: "square.and.pencil")
                    }
                    .tag(4)
            }
            .onAppear {
                selectedTab = nil
            }
        } else {
            HomeView()
        }
    }
}

#Preview {
    EventTabView(showTabs: true, selectedTab: nil)
}
