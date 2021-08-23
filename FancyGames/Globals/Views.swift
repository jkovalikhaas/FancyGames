//
//  Views.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/15/21.
//

import SwiftUI

struct Header: View {
    @EnvironmentObject var colorSource: ColorSource
    var title: String = Globals.title
    
    var body: some View {
        Text(title)
            .foregroundColor(colorSource.selectedTheme.primary)
            .font(.title)
            .bold()
            .background(colorSource.selectedTheme.secondary)
        Spacer()
    }
}
