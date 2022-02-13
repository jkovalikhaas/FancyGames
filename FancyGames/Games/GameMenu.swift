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
        MenuItem(name: MenuName.WordSearch.rawValue, view: AnyView(WordSearchInitializer())),
        MenuItem(name: MenuName.TilePuzzle.rawValue, view: AnyView(Test(text: MenuName.TilePuzzle.rawValue)))
    ]
    
    var body: some View {
        VStack {
            MainMenu(title: title, menu: menu)
        }
        .onAppear {
            if goHome.currentValue {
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
                let newItem = MenuItem(name: MenuName.Resume.rawValue, view:
                                        AnyView(WordSearchInitializer(wordsearchSave: save)))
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
