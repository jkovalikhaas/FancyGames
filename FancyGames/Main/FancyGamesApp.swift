//
//  FancyGamesApp.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/6/21.
//

import SwiftUI

@main
struct FancyGamesApp: App {
    
    var body: some Scene {
        WindowGroup {
            HomePage()
                .environmentObject(ColorSource())
        }
    }
}
