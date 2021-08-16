//
//  WordSearch.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/10/21.
//

import SwiftUI

struct WordSearch: View {
    @ObservedObject var letters = Letters()
    @State var selected = [Int]()
    @State var showPopup: Bool = false
    
    var size: Int
    var cells: [GridItem]
    var cellSize: CGFloat
    var wordController: WordController
    let coordSpace = "wordsearch"
    
    init(size: Int, controller: WordController) {
        self.size = size
        cells =  Array(repeating: .init(.flexible()), count: size)
        cellSize = (Globals.screenWidth * 0.8) / CGFloat(size)
        wordController = controller
        letters.letters = letters.createList(list: controller.grid, size: cellSize)
    }

    func reset() {
        wordController.reset()
        letters.letters = letters.createList(list: wordController.grid, size: cellSize)
        showPopup.toggle()
    }
    
    var selectDrag: some Gesture {
        DragGesture(coordinateSpace: .named(coordSpace))
            .onChanged { value in
                let startX = Int((value.startLocation.x / cellSize).rounded(.down))
                let startY = Int((value.startLocation.y / cellSize).rounded(.down))
                let startIndex = startX + startY * size
                // Return if either starting coordinate is out of bounds
                if startX < 0 || startX > size - 1 || startY < 0 || startY > size - 1 {
                    return
                }
                
                let currentX = Int((value.location.x / cellSize).rounded(.down))
                let currentY = Int((value.location.y / cellSize).rounded(.down))
                // return if any click values are out of bounds
                if currentX < 0 || currentX > size - 1 || currentY < 0 || currentY > size - 1 {
                    return
                }
                // slope from start to current
                let slope: CGFloat = abs(CGFloat(currentY - startY) / CGFloat(currentX - startX))
                
                selected = [startIndex]
                if slope == .infinity {
                    // vertical line
                    let length = Int(currentY - startY)
                    for i in 1...(abs(length)) {
                        selected.append(length > 0 ? startIndex + size * i : startIndex - size * i)
                    }
                } else if slope == 0 {
                    // horizontal line
                    let length = Int(currentX - startX)
                    for i in 1...(abs(length)) {
                        selected.append(length > 0 ? startIndex + i : startIndex - i)
                    }
                } else if (slope == 1) {
                    // diagonal line
                    let xLength = Int(currentY - startY)
                    let yLength = Int(currentX - startX)
                    for i in 1...(abs(xLength)) {
                        let rightDown = startIndex + i + size * i
                        let rightUp = startIndex + i - size * i
                        let leftDown = startIndex - i + size * i
                        let leftUp = startIndex - i - size * i
                        selected.append(xLength > 0 && yLength > 0 ? rightDown :
                                        xLength < 0 && yLength > 0 ? rightUp :
                                        xLength > 0 && yLength < 0 ? leftDown :
                                        leftUp)
                    }
                }
                letters.updateColor(list: selected, color: .Selected)
            }
            .onEnded { value in
                letters.updateColor(list: selected, color: checkFound() ? .Found : .Base)
            }
    }
    
    // returns true if Selected "finds" a string
    // if true marks found word true
    func checkFound() -> Bool {
        let letterList = letters.getLetters(list: selected)
        // build word from letters
        let tempWord = letterList.map { $0.letter }.joined(separator: "")
        // check if selected word is a word in list
        if let foundWord = wordController.used.first(where: { $0.base == tempWord || $0.base == String(tempWord.reversed()) }) {
            let nums = letterList.map { $0.word }
            // checks if all nums match foundWord's index
            if !nums.filter({ !String($0).contains(String(foundWord.index)) }).isEmpty && !nums.contains(-1) {
                return false
            }
            letters.toggleFound(list: selected)
            wordController.used[foundWord.index].found = true
            if wordController.allFound() {
                showPopup.toggle()
            }
            return true
        }
        return false
    }
    
    var body: some View {
        ZStack {
            VStack {
                LazyVGrid(columns: cells, spacing: 0) {
                    ForEach(letters.letters, id: \.id) { letter in
                        letter
                    }
                }
                .aspectRatio(1.0, contentMode: .fit)
                .frame(width: nil)
                .coordinateSpace(name: coordSpace)
                .gesture(selectDrag)
                Spacer()
                WordList(words: wordController.used)
                Spacer()
            }
            .padding(.top)
            if showPopup {
                BasePopup(action: reset)
            }
        }
    }
}

struct WordSearchContainer: View {
    let title = "Word Search"
    @ObservedObject var wordController: WordController
    
    var size: Int = 10
    
    init() {
        wordController = WordController(size: size)
    }
    
    var body: some View {
        ZStack {
            Globals.secondaryColor.ignoresSafeArea()
            VStack {
                WordSearch(size: size, controller: wordController)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(title)
                        .foregroundColor(Globals.primaryColor)
                        .font(.title.bold())
                        .accessibilityAddTraits(.isHeader)
                }
            }
        }
    }
}
