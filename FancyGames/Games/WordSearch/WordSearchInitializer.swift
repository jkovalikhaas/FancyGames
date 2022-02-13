//
//  WordSearchInitializer.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 2/13/22.
//

import SwiftUI

struct WordSearchInitializer: View {
    @FetchRequest(sortDescriptors: []) var wordCatalog: FetchedResults<WordCatalog>
    
    var wordsearchSave: WordSearchSave? = nil
    
    var body: some View {
        VStack {
            let words = generateWords()
            if let save = wordsearchSave {
                let grid: [String] = (save.grid?.components(separatedBy: ","))!
                let used: [Word] = save.wordArray.map {
                    Word(name: $0.unwrappedWord, base: $0.unwrappedBase, type: save.unwrappedCategory,
                         category: [save.unwrappedSubcategory], length: $0.count, found: $0.found, index: $0.unwrappedIndex)
                }
                let wordController = WordController(size: Int(save.size), category: save.category!, subcategory: save.subcategory!,
                                                    used: used, grid: grid, words: words)
                WordSearch(wordController: wordController, size: Double(save.size), moves: Int(save.moves), oldTime: save.time, letterSave: save.letterArray)
            } else {
                let wordController = WordController(words: words)
                WordSearchMenu(wordController: wordController)
            }
        }
    }
    
    func generateWords() -> [Word] {
        var array: [Word] = []
        
        wordCatalog.forEach { word in
            let cats = word.unwrappedCategory.components(separatedBy: ",")
            array.append(Word(name: word.unwrappedName, base: word.unwrappedBase, type: word.unwrappedType,
                              category: cats, length: word.unwrappedLength, totalFound: word.unwrappedFound))
        }
        
        return array
    }
}
