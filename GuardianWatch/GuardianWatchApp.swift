//
//  GuardianWatchApp.swift
//  GuardianWatch
//
//  Created by Work on 01/05/2024.
//

import SwiftUI

@main
struct GuardianWatchApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
