//
//  caffinateApp.swift
//  caffinate
//
//  Created by Vegard Myklebust on 29/12/2025.
//

import SwiftUI
import CoreData

@main
struct caffinateApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
