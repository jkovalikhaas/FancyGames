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
    
    // Static Variables
    static let screenWidth = UIScreen.main.bounds.size.width
    static let screenHeight = UIScreen.main.bounds.size.height
    static let screenSize = UIScreen.main.bounds.size
    
    static let primaryColor = Color.black
    static let secondaryColor = Color.white
    
    // Enums
    enum FileName: String {
        case Animals = "Animals"
    }
    
    enum SizeType: CGFloat {
        case small = 50
        case medium = 100
        case big = 200
    }
    
    //
    static func randomLetter() -> String {
        let letters = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZ")
        return String(letters.randomElement()!)
    }
    
    static func randomLetters(size: Int = 10) -> [String] {
        let letters = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZ")
        var array: [String] = []
        (0...size * size - 1).forEach { i in
            array.append(String(letters.randomElement()!))
        }
        return array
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
