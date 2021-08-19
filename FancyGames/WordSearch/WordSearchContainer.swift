//
//  WordSearchContainer.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/16/21.
//

import SwiftUI

struct WordSearchContainer: View {
    let title = "Word Search"

    @ObservedObject var wordController: WordController
    var size: Double
        
    init(size: Double = 10.0) {
        self.size = size
        wordController = WordController(size: Int(size))
    }
    
    var body: some View {
        VStack {
            WordSearch(wordController: wordController)
        }
        .modifier(BaseView(title: title))
    }
}
