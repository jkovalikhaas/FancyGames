//
//  Words.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/10/21.
//

import SwiftUI

struct Word: Codable, Equatable {
    var name: String
    var type: String
    var category: [String]
    var length: Int
    var found: Bool = false
    var index: Int = -1
}

class WordController: ObservableObject {
    var size: Int
    var words = [Word]()
    var used = [Word]()
    var grid = [String]()
    
    enum WordKeys: String {
        case name = "name"
        case category = "category"
    }
    
    init(size: Int = 10) {
        self.size = size
        words = generateWords()
        used = getUsedWords()
        grid = GridGenerator(words: used, size: self.size).finalGrid
    }
    
    func getUsedWords() -> [Word] {
        if words.isEmpty { return [] }
        var coppied = words.shuffled()
        
        var array = [Word]()
        var index = 0
        while array.count < size - 2 {
            var elem: Word = coppied.popLast()!
            if elem.name.count > size || array.contains(elem) { continue }
            index += 1
            elem.index = index
            array.append(elem)
            if words.isEmpty { break }
        }
        
        return array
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
