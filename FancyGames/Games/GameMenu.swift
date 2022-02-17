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
            words = generateWords()
            menu = []
            createMenu()
            addResume()
        }
    }
    
    func createMenu() {
        let wordController = WordController(words: words)
        
        menu.push(MenuItem(name: MenuName.TilePuzzle.rawValue, view: AnyView(Test(text: MenuName.TilePuzzle.rawValue))))
        menu.push(MenuItem(name: MenuName.WordSearch.rawValue, view: AnyView(WordSearchMenu(wordController: wordController))))
    }
    
    func addResume() {
        if let save = wordSearchSave.first {
            wordSearchResume(save: save)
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
                                    AnyView(  WordSearch(wordController: wordController, size: Double(save.size), moves: Int(save.moves), oldTime: save.time, letterSave: save.letterArray)))
            menu.insert(newItem, at: 0)
        } else {
            menu.removeAll(where: { $0.name == MenuName.Resume.rawValue })
        }
    }
    
    func generateWords() -> [Word] {
        var array: [Word] = []

        wordCatalog.forEach { word in
            let cats = word.unwrappedCategory.components(separatedBy: ",")
            array.append(Word(name: word.unwrappedName, base: word.unwrappedBase, type: word.unwrappedType,
                              category: cats, length: word.unwrappedLength, totalFound: word.unwrappedFound))
        }
        
        return array
    }
}
