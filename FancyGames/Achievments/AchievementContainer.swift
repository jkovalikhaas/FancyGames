//
//  AchievementController.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 2/17/22.
//

import SwiftUI
import GameKit

struct StatLine: View {
    @EnvironmentObject var colorSource: ColorSource

    var text: String
    var value: String
    
    var body: some View {
        VStack {
            HStack {
                Text(text)
                Spacer()
                Text(value)
            }
            .foregroundColor(colorSource.selectedTheme.primary)
            Divider()
                .background(colorSource.selectedTheme.primary)
        }
        .padding(.horizontal)
    }
}


enum GameTypes: String, CaseIterable, Identifiable {
    var id: Self { self }

    case wordSearch = "Word Search"
    case tilePuzzle = "Tile Puzzle"
}

struct AchievementContainer: View {
    var title = "Stats"
    
    @EnvironmentObject var colorSource: ColorSource
    
    @State var gameType: GameTypes = .wordSearch
    
    var body: some View {
        VStack {
            Picker("", selection: $gameType) {
                ForEach(GameTypes.allCases) { game in
                    Text(game.rawValue)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            .onAppear {
                UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor(colorSource.selectedTheme.secondary)], for: .selected)
                UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor(colorSource.selectedTheme.primary)], for: .normal)
            }
            Spacer()
            switch gameType {
            case .wordSearch:
                WordSearchStatGrid()
            case .tilePuzzle:
                TilePuzzleStatGrid()
            }
            Spacer()
        }
        .modifier(BaseView(title: title))
    }
}
