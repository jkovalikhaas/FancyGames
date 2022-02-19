//
//  MainMenu.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 9/1/21.
//

import SwiftUI

enum MenuName: String {
    // Main
    case Games = "Games"
    case Achievements = "Achievements"
    case Settings = "Settings"
    // Games
    case Resume = "Resume"
    case WordSearch = "Word Search"
    case TilePuzzle = "Tile Puzzle"
}

struct MenuItem: Identifiable {
    let name: String
    let view: AnyView
    let id = UUID()
}

struct MainMenu: View {
    @EnvironmentObject var colorSource: ColorSource
    
    @State private var selection: String?
    
    var title: String = Globals.title
    var menu: [MenuItem] = [
        MenuItem(name: MenuName.Games.rawValue, view: AnyView(GameMenu())),
        MenuItem(name: MenuName.Achievements.rawValue, view: AnyView(AchievementContainer())),
        MenuItem(name: MenuName.Settings.rawValue, view: AnyView(SettingsContainer()))
    ]
    
    var body: some View {
        ZStack {
            colorSource.selectedTheme.secondary.ignoresSafeArea()
            VStack {
                Spacer()
                Header(title: title)
                ForEach(menu) { item in
                    NavigationLink(destination: item.view, tag: item.name, selection: $selection) {
                        Text(item.name)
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
