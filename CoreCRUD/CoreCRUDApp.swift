//
//  CoreCRUDApp.swift
//  CoreCRUD
//
//  Created by Anil hadayekar on 09/12/25.
//

import SwiftUI
import FirebaseCore
import FirebaseDatabase
@main
struct CoreCRUDApp: App {
    init(){
        FirebaseApp.configure()
    }
    var body: some Scene {
        WindowGroup {
            TabViewMenu()
        }
    }
}
