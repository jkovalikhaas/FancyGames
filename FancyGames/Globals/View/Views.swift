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

struct CheckboxStyle: ToggleStyle {
    @EnvironmentObject var colorSource: ColorSource
    
    var size = Globals.screenWidth * 0.025
    var radius = 4
    
    func makeBody(configuration: Self.Configuration) -> some View {
        HStack {
            RoundedRectangle(cornerRadius: 2)
                .fill(configuration.isOn ? colorSource.selectedTheme.primary : colorSource.selectedTheme.secondary)
                .font(.body)
                .frame(width: size, height: size, alignment: .center)
                .overlay(
                    RoundedRectangle(cornerRadius: 2)
                        .stroke(colorSource.selectedTheme.primary, lineWidth: 1)
                )
                .onTapGesture {
                    configuration.isOn.toggle()
                }
            configuration.label
                .padding([.leading], size * 2)
        }
    }
}
