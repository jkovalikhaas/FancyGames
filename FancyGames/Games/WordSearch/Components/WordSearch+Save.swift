//
//  SaveWordSearch.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 12/29/21.
//

import SwiftUI
import CoreData

extension WordSearch {
    
    func updateWordsFound(foundWord: Word) {
        let catalog = WordCatalog(context: managedObject)

        if let temp = wordCatalog.filter({ $0.name == foundWord.name }).first {
            catalog.name = temp.unwrappedName
            catalog.base = temp.unwrappedBase
            catalog.type = temp.unwrappedType
            catalog.category = temp.unwrappedCategory
            catalog.length = temp.length
            catalog.found = temp.found + 1
            managedObject.delete(temp)
        }
        
        managedObject.trySave()
    }
    
    func setStats() {
        stats.forEach(managedObject.delete)
        
        let stat = WordSearchStats(context: managedObject)
        let statIndex = Int(size / 2 - 4)
        
        stat.updateTotals(save: stats.first, index: statIndex)
        stat.updateTotalMoves(save: stats.first, index: statIndex, moves: moves)
        stat.updateLowestMoves(save: stats.first, index: statIndex, moves: moves)
        stat.updateTotalTimes(save: stats.first, index: statIndex, time: timer.counter)
        stat.updateBestTime(save: stats.first, index: statIndex, time: timer.counter)

        save()
    }
    
    func save() {
        saves.forEach(managedObject.delete)
        
        let save = WordSearchSave(context: managedObject)
        save.category = wordController.category
        save.subcategory = wordController.subcategory
        save.size = Int32(size)
        save.moves = Int32(moves)
        save.time = timer.counter
        save.grid = wordController.grid.joined(separator: ",")
        save.complete = complete

        wordController.used.forEach({
            let temp = WordSave(context: managedObject)
            temp.word = $0.name
            temp.base = $0.base
            temp.found = $0.found
            temp.index = Int32($0.index)
            save.addToWords(temp)
        })
        
        var letterIndex = 0
        letters.letters.forEach({
            let temp = LetterSave(context: managedObject)
            temp.letter = $0.letter
            temp.word = Int32($0.word)
            temp.found = $0.found
            temp.index = Int32(letterIndex)
            save.addToLetters(temp)
            letterIndex += 1
        })
        
        managedObject.trySave()
    }
}
