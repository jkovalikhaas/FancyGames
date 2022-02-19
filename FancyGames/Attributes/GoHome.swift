//
//  GoHome.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 1/8/22.
//

import SwiftUI

class GoHome: ObservableObject {
    @AppStorage(AppStorageKeys.GoHome.rawValue) var goHome: Bool = false {
        didSet {
            updateValue()
        }
    }
    
    init() {
        updateValue()
    }
    
    @Published var currentValue: Bool = false
    
    func updateValue() {
        currentValue = goHome
    }
}
