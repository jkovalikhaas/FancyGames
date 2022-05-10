//
//  AchievementController.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 2/17/22.
//

import SwiftUI

struct AchievementContainer: View {
    var title = "Achievments"
    
    var body: some View {
        VStack {
            Spacer()
            WordSearchStatGrid()
            Spacer()
            TilePuzzleStatGrid()
            Spacer()
        }
        .modifier(BaseView(title: title))
    }
}
