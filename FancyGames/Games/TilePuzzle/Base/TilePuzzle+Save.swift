//
//  TilePuzzle+Save.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 5/9/22.
//

import SwiftUI

extension TilePuzzle {
    func setStats() {
        let statIndex = Int(size - 3)
        let catalog = ImageCatalog(context: managedObject)

        if let temp = imageCatalog.filter({ $0.name == image.name }).first {
            catalog.name = temp.unwrappedName
            catalog.category = temp.unwrappedCategory
            catalog.completed = temp.completed + 1
            catalog.updateTotals(save: temp, index: statIndex)
            managedObject.delete(temp)
        }
        
        stats.forEach(managedObject.delete)
        
        let stat = TilePuzzleStats(context: managedObject)
        
        stat.updateTotals(save: stats.first, index: statIndex)
        stat.updateTotalMoves(save: stats.first, index: statIndex, moves: moves)
        stat.updateLowestMoves(save: stats.first, index: statIndex, moves: moves)
        stat.updateTotalTimes(save: stats.first, index: statIndex, time: timer.counter)
        stat.updateBestTime(save: stats.first, index: statIndex, time: timer.counter)

        save()
    }
    
    func save() {
        saves.forEach(managedObject.delete)
        
        let save = TilePuzzleSave(context: managedObject)
        save.name = image.name
        save.category = image.category
        save.board = board.map({$0.index})
        save.initBoard = startBoard.map({$0.index})
        save.size = Int32(size)
        save.moves = Int32(moves)
        save.time = timer.counter
        save.complete = complete
        
        managedObject.trySave()
    }
}
