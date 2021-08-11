//
//  Words.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/10/21.
//

import SwiftUI

struct Word: Codable {
    var name: String
    var type: String
    var category: [String]
    var length: Int
    var found: Bool = false
}

struct Words {
    var words: [Word] = []
    
    enum WordKeys: String {
        case name = "name"
        case category = "category"
    }
    
    init() {
        words = generateWords()
    }
    
    func generateWords() -> [Word] {
        let json = Globals.readJSON(fileName: .Animals)
        var array: [Word] = []
        
        if let dict = json as? [String: Any] {
            for (key, value) in dict {
                if let list = value as? [Any] {
                    list.forEach { elem in
                        if let val = elem as? [String: String] {
                            if let name = val[WordKeys.name.rawValue] {
                                array.append(Word(name: name, type: key, category:
                                                    val[WordKeys.category.rawValue]!.components(separatedBy: ","),
                                                  length: name.count))
                            }
                        }
                    }
                }
            }
        }
        return array
    }
}
