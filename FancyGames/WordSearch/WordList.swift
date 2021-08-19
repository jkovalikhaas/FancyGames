//
//  WordList.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/14/21.
//

import SwiftUI

struct WordSearchSlider: View {
    @Binding var size: Double
    var action: () -> ()
    
    let min = 10.0
    let max = 16.0
    
    var body: some View {
        HStack {
            Text(String(Int(min)))
            Slider(value: $size, in: min...max, step: 2)
            .onChange(of: size) { x in
                action()
            }
            Text(String(Int(max)))
        }
        .padding(.horizontal)
    }
}

struct WordView: View {
    var word: Word
    
    var body: some View {
        Text("\(word.index + 1). \(word.name)")
            .strikethrough(word.found, color: Globals.primaryColor)
            .foregroundColor(Globals.primaryColor)
            .frame(width: Globals.screenWidth * 0.35, height: nil, alignment: .leading)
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
