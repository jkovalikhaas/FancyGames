//
//  AppStorages.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/20/21.
//

import SwiftUI

enum AppStorageKeys: String {
    case ColorTheme = "colorTheme"
}

class ColorSource: ObservableObject {
    @AppStorage(AppStorageKeys.ColorTheme.rawValue) var colorTheme: String = "Base" {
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
