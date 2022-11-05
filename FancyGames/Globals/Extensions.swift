//
//  Extensions.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/19/21.
//

import SwiftUI

extension Int {
    func random() -> Int {
        return Int.random(in: 0...self)
    }
}

extension Double {
    func toInt() -> Int {
        return Int(self.rounded(.down))
    }
    
    func round(_ places: Int) -> Double {
        let divisor = pow(10.0, Double(places))
        return (self * divisor).rounded() / divisor
    }
    
    func time() -> String {
        let minutes = Int(self) / 60 % 60
        let seconds = Int(self) % 60
        let mili = Int(self * 10) - Int(self) * 10
        return String(format: "%02i:%02i.%01i", minutes, seconds, mili)
    }
}

extension CGFloat {
    func toInt() -> Int {
        return Int(self.rounded(.down))
    }
}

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

extension Array where Element == Int {
    mutating func combine() -> Int {
        return self.reduce(0, { x, y in
            x + y
        })
    }
    
    mutating func identify() -> [IdentifiableInt] {
        return self.map({ IdentifiableInt(i: $0) })
    }
}

extension Array where Element == Double {
    mutating func combine() -> Double {
        return self.reduce(0, { x, y in
            x + y
        })
    }
}

extension CaseIterable where Self: RawRepresentable {
    static var raws: [RawValue] {
        return allCases.map { $0.rawValue }
    }
}
