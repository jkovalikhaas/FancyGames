//
//  TilePuzzle+Save.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 5/9/22.
//

import SwiftUI

extension TilePuzzle {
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
