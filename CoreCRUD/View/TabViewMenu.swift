//
//  TabViewMenu.swift
//  CoreCRUD
//
//  Created by Anil hadayekar on 09/12/25.
//

import SwiftUI

struct TabViewMenu: View {
    @State var selection:TabItem = .notesOffline
    var body: some View {
        TabView{
            ContentView()
                .tabItem { 
                    Label("Offline", systemImage: "flame")
                }
                .tag(TabItem.notesOffline)
            
            NotesFBView()
                .tabItem { 
                    Label("Online", systemImage: "flame.fill")
                }
                .tag(TabItem.notesOnline)
        }
    }
}

enum TabItem{
    case notesOffline
    case notesOnline
}

#Preview {
    TabViewMenu()
}
