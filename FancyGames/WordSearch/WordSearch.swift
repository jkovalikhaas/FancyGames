//
//  WordSearch.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/10/21.
//

import SwiftUI

struct Letter: View, Hashable {
    var id = UUID()
    var letter: String
    
    var body: some View {
        Text(letter.uppercased())
        .aspectRatio(1.0, contentMode: .fit)
        .background(Color.red)
    }
}

struct WordSearch: View {

    var size: Int = 10
    var letters: [Letter]
    var cells: [GridItem]
    
    init() {
        letters = Globals.randomLetters().map { Letter(letter: $0) }
        cells =  Array(repeating: .init(.flexible()), count: size)
    }
    
    var body: some View {
        Globals.Header(title: "Word Search")
        LazyHGrid(rows: cells) {
            ForEach(letters, id: \.id) { letter in
                letter
            }
        }
        .modifier(Globals.RoundedBorder())
        .aspectRatio(1.0, contentMode: .fit)
        Spacer()
    }
}
