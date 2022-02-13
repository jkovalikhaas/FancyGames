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
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .environmentObject(ColorSource())
                .environmentObject(GoHome())
                .environmentObject(HasLoaded())
        }
    }
}
