//
//  SudokuMenu.swift
//  FancyGames
//
//  Created by Joe Kovalik-Haas on 9/12/26.
//

import SwiftUI

struct SudokuMenu: View {
    var title = "Sudoku Menu"
    
    @EnvironmentObject var colorSource: ColorSource
    
    var body: some View {
        VStack {
            ForEach(SudokuDifficulty.allCases) { item in
                NavigationLink(destination: Sudoku(difficulty: item)) {
                    Text(item.rawValue)
                        .foregroundColor(colorSource.selectedTheme.primary)
                        .modifier(BaseModifier())
                }
            }
        }
        .modifier(BaseView(title: title))
    }
}
