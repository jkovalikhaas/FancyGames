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
    
    var body: some View {
        VStack {
            MainMenu(title: title, menu: Menus.Games.getMenu())
        }
    }
}

