//
//  SizeSlider.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 5/6/22.
//

import SwiftUI

struct SizeSlider: View {
    @EnvironmentObject var colorSource: ColorSource
    @Binding var size: Double
    
    var min = 8.0
    var max = 14.0
    var step = 2.0
    
    var body: some View {
        HStack {
            Text(String(Int(min)))
                .foregroundColor(colorSource.selectedTheme.primary)
            Slider(value: $size, in: min...max, step: step)
                .accentColor(colorSource.selectedTheme.primary)
            Text(String(Int(max)))
                .foregroundColor(colorSource.selectedTheme.primary)
        }
        .padding(.horizontal)
    }
}
