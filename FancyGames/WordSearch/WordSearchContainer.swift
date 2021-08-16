//
//  WordSearchContainer.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/16/21.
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

struct WordSearchContainer: View {
    let title = "Word Search"
    
    @ObservedObject var letters = Letters()
    @ObservedObject var wordController: WordController
    @State private var selected = [Int]()
    @State private var showPopup: Bool = false
    @State private var size: Double
    @State var cells: [GridItem]
    @State var cellSize: CGFloat

    init(size: Double = 10.0) {
        self.size = size
        cells = Array(repeating: .init(.flexible()), count: Int(size))
        cellSize = (Globals.screenWidth * 0.8) / CGFloat(size)
        wordController = WordController(size: Int(size))
        letters.letters = letters.createList(list: wordController.grid, size: cellSize)
    }
    
    func reset() {
        showPopup = false
        cells = Array(repeating: .init(.flexible()), count: Int(size))
        cellSize = (Globals.screenWidth * 0.8) / CGFloat(size)
        wordController.reset(size: Int(size))
        letters.letters = letters.createList(list: wordController.grid, size: cellSize)
    }

    var body: some View {
        ZStack {
            VStack {
                WordSearchSlider(size: $size, action: reset)
                WordSearch(letters: letters, wordController: wordController, showPopup: $showPopup,
                           size: $size, cells: $cells, cellSize: $cellSize)
                Spacer()
                WordList(words: wordController.used)
                Spacer()
            }
            if showPopup {
                BasePopup(action: reset)
            }
        }
        .modifier(BaseView(title: title))
    }
}

