//
//  Words.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/10/21.
//

import SwiftUI

struct Word: Codable, Equatable {
    var name: String
    var base: String
    var type: String
    var category: [String]
    var length: Int
    var found: Bool = false
    var index: Int = -1
    var totalFound: Int = 0
}

class WordController: ObservableObject {
    var size: Int
    var category: String
    var subcategory: String
    var words = [Word]()
    var used = [Word]()
    var grid = [String]()
    
    var categories: [String: [String]] = ["All": []]
    
    enum WordKeys: String {
        case name = "name"
        case category = "category"
        case found = "found"
    }
    
    init(size: Int = 10, category: String = "All", subcategory: String = "All") {
        self.size = size
        self.category = category
        self.subcategory = subcategory
        words = generateWords()
        filterCategories()
    }
    
    init(size: Int = 10, category: String, subcategory: String, used: [Word], grid: [String]) {
        self.size = size
        self.category = category
        self.subcategory = subcategory
        self.used = used
        self.grid = grid
        words = generateWords()
        filterCategories()
    }
    
    func setUp(size: Int = 10, category: String = "All", subcategory: String = "All") {
        self.size = size
        self.category = category
        self.subcategory = subcategory
        used = getUsedWords()
        grid = GridGenerator(words: used, size: size).finalGrid
    }
    
    func filterCategories() {
        categories.keys.forEach { x in
            if var cats = categories[x] {
                cats.forEach { cat in
                    let list = words.filter { $0.category.contains(cat) }
                    if list.count < 6 {
                        cats.removeAll(where: { $0 == cat })
                        categories[x] = cats
                    }
                }
                cats.sort()
                cats.insert("All", at: 0)
                categories[x] = cats
            }
        }
    }
    
    func getUsedWords() -> [Word] {
        if words.isEmpty { return [] }
        var coppied = words.shuffled()

        if category != "All" {
            coppied = coppied.filter { x in
                x.type.contains(category)
            }
        }
        
        if subcategory != "All" {
            coppied = coppied.filter { x in
                x.category.contains(subcategory)
            }
        }

        var array = [Word]()
        while array.count < size - 2 {
            if coppied.isEmpty { break }
            let elem: Word = coppied.popLast()!
            if elem.name.count > size || array.contains(elem) { continue }
            array.append(elem)
        }

        array.sort(by: { $0.name < $1.name })
        for i in (0...array.count - 1) {
            array[i].index = i
        }
        
        return array
    }
    
    // Generates Words from json
    func generateWords() -> [Word] {
        let json = Globals.readJSON()
        var array: [Word] = []

        for (key, value) in json {
            value.forEach { list in
                if let dict = list as? [String: String] {
                    if let name = dict[WordKeys.name.rawValue] {
                        let base = Globals.removeNonAlpha(s: name)
                        let cats = dict[WordKeys.category.rawValue]!.components(separatedBy: ",")
                        let totalFound: Int = Int(dict[WordKeys.found.rawValue]!)!
                        if !categories.keys.contains(key) {
                            categories[key] = []
                        }
                        cats.forEach { x in
                            if var temp = categories[key] {
                                if !temp.contains(x) && x != "" {
                                    temp.append(x)
                                    categories[key] = temp
                                }
                            }
                        }
                        array.append(Word(name: name, base: base, type: key,
                                          category: cats, length: base.count, totalFound: totalFound))
                    }
                }
            }
        }
        
        return array
    }
    
    func getTitle() -> String {
        if category == "All" || subcategory == "All" {
            return category
        } else {
            return subcategory
        }
    }
    
    func reset(size: Int = 10) {
        self.size = size
        words.shuffle()
        used = getUsedWords()
        grid = GridGenerator(words: used, size: size).finalGrid
    }
    
    // checks if all words have been found
    func allFound() -> Bool {
        return used.filter { !$0.found }.isEmpty
    }
    
    func getWords() -> [String] {
        return used.map { $0.base }
    }
}
