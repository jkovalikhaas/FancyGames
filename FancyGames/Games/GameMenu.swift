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
    
    @State var menu: [MenuItem] = [
        MenuItem(name: MenuName.WordSearch.rawValue, view: AnyView(WordSearchMenu())),
        MenuItem(name: MenuName.TilePuzzle.rawValue, view: AnyView(Test(text: MenuName.TilePuzzle.rawValue)))
    ]
    
    var body: some View {
        VStack {
            MainMenu(title: title, menu: menu)
        }
    }
}
