//
//  Globals.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/7/21.
//

/**
 * Holds global variables
 */

import SwiftUI

struct Globals {
    static let title = "Fancy Games"
    static let caps = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZ")
    
    // Static Variables
    static let screenWidth = UIScreen.main.bounds.size.width
    static let screenHeight = UIScreen.main.bounds.size.height
    static let screenSize = UIScreen.main.bounds.size
    
    // Enums
    enum FileName: String {
        case Animals = "Animals"
    }
    
    enum SizeType {
        case small, medium, big
        
        func getDimensions() -> (CGFloat, CGFloat) {
            let wide: CGFloat = Globals.screenWidth * 0.8
            let thin: CGFloat = Globals.screenWidth * 0.35
            let tall: CGFloat = Globals.screenHeight / 4
            let short: CGFloat = Globals.screenHeight / 16
            
            switch self {
            case .small:
                return (thin, short)
            case .medium:
                return (wide, short)
            case .big:
                return (wide, tall)
            }
        }
    }
    
    //
    static func getPalette(theme: ColorTheme = .Base) -> Palette {
        return theme.getPalette()
    }
    
    //
    static func findPalette(_ name: String) -> Palette {
        switch name {
        case ColorTheme.Base.rawValue:
            return ColorTheme.Base.getPalette()
        case ColorTheme.Dark.rawValue:
            return ColorTheme.Dark.getPalette()
        case ColorTheme.Blue.rawValue:
            return ColorTheme.Blue.getPalette()
        case ColorTheme.DarkBlue.rawValue:
            return ColorTheme.DarkBlue.getPalette()
        default:
            return ColorTheme.Base.getPalette()
        }
    }
    
    // Gets random capital letter
    static func randomLetter() -> String {
        return String(caps.randomElement()!)
    }
    
    // Remove non alphebetical characters from string
    static func removeNonAlpha(s: String) -> String {
        var temp = s.uppercased()
        temp.removeAll(where: { !caps.contains($0) })
        return temp
    }
    
    // check if all contents in an array are homogeneous
    static func arrayIsHomo(array: [AnyHashable]) -> Bool {
        return array.allSatisfy { $0 == array.last }
    }
    
    //
    struct BaseIterator: Hashable, Identifiable {
        let title: String
        let id = UUID()
    }
    
    static func createIterable(array: [String]) -> [BaseIterator] {
        return array.map { BaseIterator(title: $0) }
    }
    
    //
    static func readJSON(fileName: FileName) -> Any? {
        var json: Any?
        let file = fileName.rawValue
        if let path = Bundle.main.path(forResource: file, ofType: "json") {
            do {
                let fileUrl = URL(fileURLWithPath: path)
                // Getting data from JSON file using the file URL
                let data = try Data(contentsOf: fileUrl, options: .mappedIfSafe)
                json = try? JSONSerialization.jsonObject(with: data)
            } catch {
                // Handle error here
            }
        }
        return json
    }
}
