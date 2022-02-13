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
    
    @FetchRequest(sortDescriptors: []) var wordCatalog: FetchedResults<WordCatalog>
    
    @EnvironmentObject var colorSource: ColorSource
    @EnvironmentObject var goHome: GoHome
    @EnvironmentObject var hasLoaded: HasLoaded
    
    var body: some View {
        NavigationView {
            MainMenu()
                .onAppear {
                    if hasLoaded.currentValue != hasLoaded.hasLoaded {
                        loadWordCatalog()
                        hasLoaded.hasLoaded = true
                    }
                    goHome.goHome = false
                }
        }
        .navigationViewStyle(StackNavigationViewStyle())
        .navigationBarColor(UIColor(colorSource.selectedTheme.secondary), UIColor(colorSource.selectedTheme.primary))
    }
    
    func loadWordCatalog() {
        let json = Globals.readJSON()

        for (key, value) in json {
            value.forEach { list in
                if let dict = list as? [String: String] {
                    if let name = dict[WordKeys.name.rawValue] {
                        if !wordCatalog.map({ $0.unwrappedName }).contains(name) {
                            let base = Globals.removeNonAlpha(s: name)
                            let word = WordCatalog(context: managedObject)
                            word.name = name
                            word.type = key
                            word.category = dict[WordKeys.category.rawValue]
                            word.found = 0
                            word.base = base
                            word.length = Int32(base.count)
                            managedObject.trySave()
                        }
                    }
                }
            }
        }
    }
}
