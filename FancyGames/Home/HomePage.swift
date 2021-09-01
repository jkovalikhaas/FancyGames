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
    @EnvironmentObject var colorSource: ColorSource
    
    var body: some View {
        NavigationView {
            MainMenu()
        }
        .navigationBarColor(UIColor(colorSource.selectedTheme.secondary), UIColor(colorSource.selectedTheme.primary))
    }
}
