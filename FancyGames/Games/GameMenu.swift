//
//  GamesMenu.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 9/1/21.
//

import SwiftUI

struct GameMenu: View {
    var title = "Games"
    
    @EnvironmentObject var colorSource: ColorSource
    @EnvironmentObject var goHome: GoHome
    
    @Environment(\.managedObjectContext) internal var managedObject
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    @FetchRequest(sortDescriptors: []) var wordSearchSave: FetchedResults<WordSearchSave>
    @FetchRequest(sortDescriptors: []) var tilePuzzleSave: FetchedResults<TilePuzzleSave>
    @FetchRequest(sortDescriptors: []) var wordCatalog: FetchedResults<WordCatalog>

    @State var words = [Word]()
    @State var menu: [MenuItem] = []
    
    var body: some View {
        VStack {
            MainMenu(title: title, menu: menu)
        }
        .onAppear {
            if goHome.currentValue {
                self.presentationMode.wrappedValue.dismiss()
            }
            words = wordCatalog.generateWords()
            menu = []
            createMenu()
            addResume()
        }
    }
    
    func createMenu() {
        let wordController = WordController(words: words)
        
        menu.push(MenuItem(name: MenuName.TilePuzzle.rawValue, view: AnyView(TilePuzzleMenu())))
        menu.push(MenuItem(name: MenuName.WordSearch.rawValue, view: AnyView(WordSearchMenu(wordController: wordController))))
        menu.push(MenuItem(name: MenuName.Sudoku.rawValue, view: AnyView(SudokuMenu())))
    }
    
    func addResume() {
        if let save = wordSearchSave.first {
            wordSearchResume(save: save)
        } else if let save = tilePuzzleSave.first {
            tilePuzzleResume(save: save)
        }
    }
    
    func wordSearchResume(save: WordSearchSave) {
        let isSaved = save.complete
        if !isSaved {
            let grid: [String] = (save.grid?.components(separatedBy: ","))!
            let used: [Word] = save.wordArray.map {
                Word(name: $0.unwrappedWord, base: $0.unwrappedBase, type: save.unwrappedCategory,
                     category: [save.unwrappedSubcategory], length: $0.count, found: $0.found, index: $0.unwrappedIndex)
            }
            let wordController = WordController(size: Int(save.size), category: save.category!, subcategory: save.subcategory!,
                                                used: used, grid: grid, words: words)
            let newItem = MenuItem(name: MenuName.Resume.rawValue, view:
                                    AnyView(WordSearch(wordController: wordController, size: Double(save.size), moves: Int(save.moves), oldTime: save.time, letterSave: save.letterArray)))
            menu.insert(newItem, at: 0)
        } else {
            menu.removeAll(where: { $0.name == MenuName.Resume.rawValue })
        }
    }
    
    func tilePuzzleResume(save: TilePuzzleSave) {
        let isSaved = save.complete
        if !isSaved {
            let image = ImageOption(image: Image(save.unwrappedName), name: save.unwrappedName, category: save.unwrappedCategory)
            let newItem = MenuItem(name: MenuName.Resume.rawValue, view:
                                    AnyView(TilePuzzle(complete: save.complete, size: Double(save.size),
                                                       image: image, moves: Int(save.moves), oldTime: save.time,
                                                       intBoard: save.unwrappedBoard, intStart: save.unwrappedInitBoard)))
            menu.insert(newItem, at: 0)
        } else {
            menu.removeAll(where: { $0.name == MenuName.Resume.rawValue })
        }
    }
}
