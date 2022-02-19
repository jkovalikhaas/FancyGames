//
//  Catagories.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 2/17/22.
//

import SwiftUI

class Categories: ObservableObject {
    @AppStorage(AppStorageKeys.Categories.rawValue) var categories: [String] = [] {
        didSet {
            updateTheme()
        }
    }
    
    init() {
        updateTheme()
    }
    
    @Published var currentCategories: [String: [String]] = ["All": []]
    
    func updateTheme() {
        
    }
}
