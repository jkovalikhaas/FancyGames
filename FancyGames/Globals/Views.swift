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

struct BasePopup: View {
    @EnvironmentObject var colorSource: ColorSource
    var title: String = "Congratulations"
    var action: () -> ()
    
    var body: some View {
        VStack {
            Text(title)
                .foregroundColor(colorSource.selectedTheme.primary)
                .font(.title)
            Button("Reset") {
                action()
            }
        }
        .padding()
        .background(colorSource.selectedTheme.secondary)
        .modifier(BaseModifier(size: .big))
    }
}
