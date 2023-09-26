//
//  houbyAppApp.swift
//  houbyApp
//
//  Created by Lucie Pacáková on 19.09.2023.
//

import SwiftUI

@main
struct houbyAppApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
