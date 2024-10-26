//
//  ColorSource.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 9/24/21.
//

import SwiftUI

class ColorSource: ObservableObject {
    @AppStorage(AppStorageKeys.ColorTheme.rawValue) var colorTheme: String = "Dark Blue" {
        didSet {
            updateTheme()
        }
    }
    
    init() {
        updateTheme()
    }
    
    @Published var selectedTheme: Palette = ColorTheme.Base.getPalette()
    
    func updateTheme() {
        selectedTheme = Globals.findPalette(colorTheme)
    }
}
