//
//  MainMenu.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 9/1/21.
//

import SwiftUI

enum Menus: CaseIterable {
    case Main, Games
    
    func getMenu() -> [MenuItem] {
        switch self {
        case .Main:
            return [.Games, .Profile, .Settings]
        case .Games:
            return [.WordSearch, .TilePuzzle]
        }
    }
}

enum MenuItem: String, CaseIterable {
    // Main
    case Games = "Games"
    case Profile = "Profile"
    case Settings = "Settings"
    // Games
    case WordSearch = "Word Search"
    case TilePuzzle = "Tile Puzzle"
    
    func getDestination() -> some View {
        switch self {
        case .Games:
            return AnyView(GameMenu())
        case .Profile:
            return AnyView(Test(text: self.rawValue))
        case .Settings:
            return AnyView(SettingsContainer())

        case .WordSearch:
            return AnyView(WordSearchMenu())
        case .TilePuzzle:
            return AnyView(Test(text: self.rawValue))
        }
    }
}

struct MainMenu: View {
    @EnvironmentObject var colorSource: ColorSource
    
    @State private var selection: String?
    
    var title: String = Globals.title
    var menu = Menus.Main.getMenu()
    
    var body: some View {
        ZStack {
            colorSource.selectedTheme.secondary.ignoresSafeArea()
            VStack {
                Header(title: title)
                ForEach(menu, id: \.self) { item in
                    NavigationLink(destination: item.getDestination(), tag: item.rawValue, selection: $selection) {
                        Text(item.rawValue)
                           .foregroundColor(colorSource.selectedTheme.primary)
                           .modifier(BaseModifier())
                    }
                    Spacer()
                }
                Spacer()
            }
            .background(colorSource.selectedTheme.secondary)
        }
        .modifier(BaseView(title: "", show: title != Globals.title))
    }
}

struct Test: View {
    var text: String

    var body: some View {
        Text(text.capitalized)
    }
}
