//
//  SettingsContainer.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/31/21.
//

import SwiftUI

struct SettingsContainer: View {
    let title = "Settings"
    
    @EnvironmentObject var colorSource: ColorSource
    
    @State private var showColor: Bool = false
    
    var body: some View {
        VStack {
            VStack {
                Text("Theme")
                    .foregroundColor(colorSource.selectedTheme.primary)
                    .modifier(BaseModifier(size: .small))
                    .onTapGesture {
                        showColor = true
                    }
            }
            .popover(isPresented: $showColor) {
                ThemePicker(showing: $showColor)
            }
        }
        .modifier(BaseView(title: title))
    }
}

