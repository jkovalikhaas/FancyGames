//
//  SetUp.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 2/12/22.
//

import SwiftUI

class SetUp {
    @Environment(\.managedObjectContext) internal var managedObject

    @FetchRequest(sortDescriptors: []) var wordCatalog: FetchedResults<WordCatalog>

    init() {
        print(wordCatalog)
    }
    
    
}
