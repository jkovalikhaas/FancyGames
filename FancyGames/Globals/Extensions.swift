//
//  Extensions.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/19/21.
//

import SwiftUI

extension Color {
    init(hex: Int, opacity: Double = 1.0) {
        let red = Double((hex & 0xff0000) >> 16) / 255.0
        let green = Double((hex & 0xff00) >> 8) / 255.0
        let blue = Double((hex & 0xff) >> 0) / 255.0
        self.init(.sRGB, red: red, green: green, blue: blue, opacity: opacity)
    }
}

extension Array {
    mutating func push(_ elem: Element) {
        self.insert(elem, at: 0)
    }
    
    mutating func replaceFirst(_ elem: Element) {
        self.removeFirst()
        self.push(elem)
    }
}
