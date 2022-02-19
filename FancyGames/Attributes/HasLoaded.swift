//
//  HasLoaded.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 2/17/22.
//

import SwiftUI

class HasLoaded: ObservableObject {
    @AppStorage(AppStorageKeys.GoHome.rawValue) var hasLoaded: Bool = false {
        didSet {
            updateValue()
        }
    }
    
    init() {
        currentValue = false
    }
    
    @Published var currentValue: Bool = false
    
    func updateValue() {
        currentValue = hasLoaded
    }
}
