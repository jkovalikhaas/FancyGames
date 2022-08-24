//
//  WordSearch.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 9/1/21.
//

import SwiftUI
import CoreData

struct WordSearch: View {
    let coordSpace = "wordsearch"
    
    @EnvironmentObject var colorSource: ColorSource
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @Environment(\.managedObjectContext) internal var managedObject

    @FetchRequest(sortDescriptors: []) var wordCatalog: FetchedResults<WordCatalog>
    @FetchRequest(sortDescriptors: []) var saves: FetchedResults<WordSearchSave>
    @FetchRequest(sortDescriptors: []) var stats: FetchedResults<WordSearchStats>
    @FetchRequest(sortDescriptors: []) var tilePuzzle: FetchedResults<TilePuzzleSave>

    @ObservedObject var wordController: WordController
    @ObservedObject var letters = Letters()
    @ObservedObject var timer = TimerController()
    
    @State var showPopup: Bool = false
    @State var complete: Bool = false
    @State var hidingTimer: Bool = false

    @State var selected = [Int]()
    @State var size: Double = 10.0
    @State var cells = [GridItem]()
    @State var cellSize: CGFloat = 30.0
    @State var moves: Int = 0
    
    var oldTime: Double = -1.0
    var letterSave = [LetterSave]()
    
    func reset() {
        showPopup = false
        complete = false
        timer.reset()
        moves = 0
        wordController.reset()
        letters.reset()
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
            updateWordsFound(foundWord: foundWord)
            if wordController.allFound() {
                timer.pause()
                showPopup = true
                complete = true
                setStats()
            }
            return true
        }
        return false
    }
    
    var body: some View {
        ZStack {
            VStack {
                Spacer()
                HStack {
                    Text("Moves: \(moves)")
                        .foregroundColor(colorSource.selectedTheme.primary)
                    Spacer()
                    Text("Timer: \(timer.getTime())")
                        .foregroundColor(colorSource.selectedTheme.primary)
                }
                .opacity(hidingTimer ? 0 : 1)
                .modifier(Centered())
                Spacer()
                LazyVGrid(columns: cells, spacing: 0) {
                    ForEach(letters.letters, id: \.id) { letter in
                        letter
                    }
                }
                .aspectRatio(1.0, contentMode: .fit)
                .frame(width: nil)
                .coordinateSpace(name: coordSpace)
                .gesture(complete ? nil : selectDrag)
                Spacer()
                WordList(words: wordController.used)
                Spacer()
            }
        }
        .onAppear {
            DispatchQueue.main.async {
                if oldTime > 0 {
                    timer.setTime(time: oldTime)
                }
                cells = Array(repeating: .init(.flexible()), count: Int(size))
                cellSize = (Globals.screenWidth * 0.8) / CGFloat(size)
                if letterSave.isEmpty {
                    letters.createList(list: wordController.grid, size: cellSize)
                } else {
                    letters.createList(list: letterSave, size: cellSize)
                }
                
                tilePuzzle.forEach(managedObject.delete)
                save()
            }
        }
        .onChange(of: showPopup) { _ in
            if showPopup {
                save()
            }
        }
        .modifier(GameView(title: wordController.getTitle(), reset: reset, timer: timer,
                           showMenu: $showPopup, complete: $complete, hiding: $hidingTimer))
    }
}
