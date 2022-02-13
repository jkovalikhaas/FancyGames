//
//  HasLoaded.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 2/12/22.
//

import SwiftUI

class HasLoaded: ObservableObject {
    @AppStorage(AppStorageKeys.HasLoaded.rawValue) var hasLoaded: Bool = false {
        didSet {
            updateTheme()
        }
    }
    
    @Published var currentValue: Bool = false
    
    func updateTheme() {
        currentValue = hasLoaded
    }
}
