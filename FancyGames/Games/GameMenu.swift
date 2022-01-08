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

    @State var menu: [MenuItem] = [
        MenuItem(name: MenuName.WordSearch.rawValue, view: AnyView(WordSearchMenu())),
        MenuItem(name: MenuName.TilePuzzle.rawValue, view: AnyView(Test(text: MenuName.TilePuzzle.rawValue)))
    ]
    
    var body: some View {
        VStack {
            MainMenu(title: title, menu: menu)
        }
        .onAppear {
            if (goHome.currentValue) {
                self.presentationMode.wrappedValue.dismiss()
            }
            addResume()
        }
    }
    
    func addResume() {
        if let save = wordSearchSave.first {
            let isSaved = save.complete
            let hasResume = menu.filter({ $0.name == MenuName.Resume.rawValue }).isEmpty
            if !isSaved {
                let grid: [String] = (save.grid?.components(separatedBy: ","))!
                let used: [Word] = save.wordArray.map {
                    Word(name: $0.unwrappedWord, base: $0.unwrappedBase, type: save.unwrappedCategory,
                         category: [save.unwrappedSubcategory], length: $0.count, found: $0.found, index: $0.unwrappedIndex)
                }
                let wordController = WordController(size: Int(save.size), category: save.category!, subcategory: save.subcategory!,
                                                    used: used, grid: grid)
                
                let newItem = MenuItem(name: MenuName.Resume.rawValue, view:
                                        AnyView(WordSearchContainer(size: Double(save.size), category: save.category!,
                                                                    subcategory: save.subcategory!, wordController: wordController,
                                                                    moves: Int(save.moves), time: save.time, resume: true,
                                                                    letterSave: save.letterArray)))
                if hasResume {
                    menu.insert(newItem, at: 0)
                } else {
                    menu[0] = newItem
                }
            } else {
                menu.removeAll(where: { $0.name == MenuName.Resume.rawValue })
            }
        }
    }
}
