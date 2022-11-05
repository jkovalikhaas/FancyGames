//
//  AchievementController.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 2/17/22.
//

import SwiftUI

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
    
    func next(circular: Bool = false) -> Self {
        let values = GameTypes.raws
        if let index = values.firstIndex(of: self.rawValue) {
            if index == values.count - 1 {
                return circular ? GameTypes.allCases[0] : self
            }
            return GameTypes.allCases[index + 1]
        }
        return self
    }
    
    func prev(circular: Bool = false) -> Self {
        let values = GameTypes.raws
        if let index = values.firstIndex(of: self.rawValue) {
            if index == 0 {
                return circular ? GameTypes.allCases[values.count - 1] : self
            }
            return GameTypes.allCases[index - 1]
        }
        return self
    }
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
        .coordinateSpace(name: title)
        .gesture(swipeView)
    }
}

extension AchievementContainer {
    var swipeView: some Gesture {
        DragGesture(coordinateSpace: .named(title))
            .onEnded { value in
                let startX = value.startLocation.x
                let currentX = value.location.x
                
                if currentX > startX {
                    gameType = gameType.next()
                } else if currentX < startX {
                    gameType = gameType.prev()
                }
            }
    }
}
