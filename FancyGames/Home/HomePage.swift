//
//  HomePage.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/9/21.
//

/**
 * Home Page
 */

import SwiftUI
import CoreData

struct HomePage: View {
    @Environment(\.managedObjectContext) private var managedObject
    
    @EnvironmentObject var colorSource: ColorSource
    @EnvironmentObject var goHome: GoHome
    
    var body: some View {
        NavigationView {
            MainMenu()
                .onAppear {
                    goHome.goHome = false
                }
        }
        .navigationViewStyle(StackNavigationViewStyle())
        .navigationBarColor(UIColor(colorSource.selectedTheme.secondary), UIColor(colorSource.selectedTheme.primary))
    }
}
