//
//  WordSearchContainer.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/16/21.
//

import SwiftUI

struct WordSearchContainer: View {
    let title = "Word Search"

    var size: Double
    var category: String
    var wordController: WordController
    
    var body: some View {
        return VStack {
            WordSearch(wordController: wordController, size: size)
                .onAppear {
                    wordController.setUp(size: Int(size), category: category)
                }
        }
        .modifier(BaseView(title: title))
    }
}
