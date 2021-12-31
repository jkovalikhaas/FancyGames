//
//  WordSearchContainer.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/16/21.
//

import SwiftUI

struct WordSearchContainer: View {
    var size: Double
    var category: String
    var subcategory: String
    var wordController: WordController
    var moves: Int = 0
    var time: Double = 0.0
    var resume: Bool = false
    var letterSave = [LetterSave]()
    
    var body: some View {
        VStack {
            if resume {
                WordSearch(wordController: wordController, size: size, moves: moves, oldTime: time, letterSave: letterSave)
            } else {
                WordSearch(wordController: wordController, size: size)
                    .onAppear {
                        wordController.setUp(size: Int(size), category: category, subcategory: subcategory)
                    }
            }
        }
    }
}
