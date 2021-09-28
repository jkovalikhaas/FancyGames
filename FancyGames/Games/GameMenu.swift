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
    @ObservedObject private var wordSearchSave = WordSearchData()
    
    @State var menu: [MenuItem] = [
        MenuItem(name: MenuName.WordSearch.rawValue, view: AnyView(WordSearchMenu())),
        MenuItem(name: MenuName.TilePuzzle.rawValue, view: AnyView(Test(text: MenuName.TilePuzzle.rawValue)))
    ]
    
    func setResume() {
        if wordSearchSave.scrums.isSaved {
            let wordController = WordController(size: wordSearchSave.scrums.size, category: wordSearchSave.scrums.category,
                                                subcategory: wordSearchSave.scrums.subcategory)
            let resume = WordSearchContainer(size: Double(wordSearchSave.scrums.size), category: wordSearchSave.scrums.category,
                                             subcategory: wordSearchSave.scrums.subcategory, wordController: wordController)
            let item = MenuItem(name: MenuName.Resume.rawValue, view: AnyView(resume))
            if menu.contains(where: { $0.name == MenuName.Resume.rawValue }) {
                menu.replaceFirst(item)
            } else {
                menu.push(item)
            }
        }
    }
    
    var body: some View {
        VStack {
            MainMenu(title: title, menu: menu)
        }
        .onAppear {
            wordSearchSave.load()
            setResume()
        }
    }
}
