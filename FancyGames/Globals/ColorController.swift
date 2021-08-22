//
//  ColorController.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/19/21.
//

import SwiftUI

struct Palette {
    var primary: Color
    var secondary: Color
    var tertiary: Color
    var highlight: Color
    var detail: Color
    var title: String
    
    func dark() -> Palette {
        return Palette(primary: self.secondary, secondary: self.primary, tertiary: self.tertiary,
                       highlight: self.highlight, detail: self.detail, title: "Dark \(self.title)")
    }
    
    func colorList() -> [Color] {
        return [primary, secondary, tertiary, highlight, detail]
    }
}

enum ColorTheme: String, CaseIterable {
    case Base = "Base"
    case Dark = "Dark Base"
    case Blue = "Blue"
    case DarkBlue = "Dark Blue"
    
    func getPalette() -> Palette {
        switch self {
        case .Base:
            return Palette(primary: Color(hex: 0x172121), secondary: Color(hex: 0xF3FAF0), tertiary: Color(hex: 0x444554),
                           highlight: Color(hex: 0xA7ABDD), detail: Color(hex: 0x9993B2), title: self.rawValue)
        case .Dark:
            return ColorTheme.Base.getPalette().dark()
        case .Blue:
            return Palette(primary: Color(hex: 0x03256c), secondary: Color(hex: 0xffffff), tertiary: Color(hex: 0x2541b2),
                           highlight: Color(hex: 0x06bee1), detail: Color(hex: 0x1768ac), title: self.rawValue)
        case .DarkBlue:
            return ColorTheme.Blue.getPalette().dark()
        }
    }
}

struct ThemePicker: View {
    var title = "Color Scheme"
    
    @EnvironmentObject var colorSource: ColorSource
    @Binding var showing: Bool
    
    var cells: [GridItem] = Array(repeating: .init(.flexible()), count: 2)
    
    var body: some View {
        VStack {
            Text(title)
                .foregroundColor(colorSource.selectedTheme.primary)
                .font(.title)
            LazyVGrid(columns: cells) {
                ForEach(ColorTheme.allCases, id: \.self) { item in
                    Text(item.getPalette().title)
                        .foregroundColor(item.getPalette().primary)
                        .modifier(BaseModifier(size: .small,
                                               foreground: item.getPalette().primary, background: item.getPalette().secondary))
                        .onTapGesture {
                            showing = false
                            colorSource.colorTheme = item.rawValue
                        }
                }
            }
        }
        .modifier(BaseModifier(size: .big))
    }
}
