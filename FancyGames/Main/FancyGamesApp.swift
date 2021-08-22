//
//  FancyGamesApp.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/6/21.
//

import SwiftUI

@main
struct FancyGamesApp: App {
    let persistenceController = PersistenceController.shared
    
    var body: some Scene {
        WindowGroup {
            HomePage()
                .environmentObject(ColorSource())
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
