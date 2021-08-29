//
//  WordList.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/14/21.
//

import SwiftUI

struct WordView: View {
    @EnvironmentObject var colorSource: ColorSource
    var word: Word
    
    var body: some View {
        Text("\(word.index + 1). \(word.name)")
            .strikethrough(word.found, color: colorSource.selectedTheme.primary)
            .foregroundColor(colorSource.selectedTheme.primary)
            .frame(width: Globals.screenWidth * 0.35, height: nil, alignment: .leading)
            .truncationMode(.tail)
    }
}

struct WordList: View {
    var words: [Word]
    var cells: [GridItem]
    
    init(words: [Word]) {
        self.words = words
        cells = Array(repeating: .init(.flexible()), count: 2)
    }
    
    var body: some View {
        LazyVGrid(columns: cells) {
            ForEach(words, id: \.base) { word in
                WordView(word: word)
            }
        }
        .frame(width: Globals.screenWidth * 0.75, height: nil, alignment: .center)
    }
}
