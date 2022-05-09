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
    static let images = 243
    
    // Static Variables
    static let screenWidth = UIScreen.main.bounds.size.width
    static let screenHeight = UIScreen.main.bounds.size.height
    static let screenSize = UIScreen.main.bounds.size
    
    enum SizeType {
        case small, medium, big
        
        func getDimensions() -> (CGFloat, CGFloat) {
            let wide: CGFloat = Globals.screenWidth * 0.8
            let thin: CGFloat = Globals.screenWidth * 0.30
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
        for x in ColorTheme.allCases {
            if x.rawValue == name {
                return x.getPalette()
            }
        }
        return ColorTheme.Base.getPalette()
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
    static func readJSON() -> [String: [Any]] {
        var dict = [String: [Any]]()
        
        JSONFiles.allCases.forEach { file in
            if let path = Bundle.main.path(forResource: String(describing: file), ofType: "json") {
                do {
                    let fileUrl = URL(fileURLWithPath: path)
                    // Getting data from JSON file using the file URL
                    let data = try Data(contentsOf: fileUrl, options: .mappedIfSafe)
                    if let json = try? JSONSerialization.jsonObject(with: data) {
                        if let temp = json as? [String: [Any]] {
                            if let s = temp.keys.first {
                                dict[s] = temp[s]
                            }
                        }
                    }
                } catch {
                    // Handle error here
                }
            }
        }
        
        return dict
    }
    
    //
    static func getImages(category: String) -> [ImageOption] {
        var array = [ImageOption]()
        
        let fm = FileManager.default
        let path = Bundle.main.resourcePath!
        let imagePath = "\(path)/\(category)"

        do {
            let items = try fm.contentsOfDirectory(atPath: imagePath)
            
            for item in items {
                let url = URL(fileURLWithPath: "\(imagePath)/\(item)")
                let data = try Data(contentsOf: url)
                if let image = UIImage(data: data) {
                    array.append(ImageOption(image: Image(uiImage: image), name: item, uiImage: image))
                }
            }
        } catch {
            // failed to read directory – bad permissions, perhaps?
        }
        return array.sorted(by: {$0.name < $1.name})
    }
}
