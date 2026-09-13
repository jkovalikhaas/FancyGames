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
    var error: Color = Color.red
    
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
    case CalmLuxury = "Calm Luxury"
    case DarkLuxury = "Dark Luxury"
    case Red = "Red"
    case DarkRed = "Dark Red"
    case Green = "Green"
    case DarkGreen = "Dark Green"
    case Blue = "Blue"
    case DarkBlue = "Dark Blue"
    case Purple = "Purple"
    case DarkPurple = "Dark Purple"
    
    func getPalette() -> Palette {
        switch self {
        case .Base:
            return Palette(primary: Color(hex: 0x172121), secondary: Color(hex: 0xF3FAF0), tertiary: Color(hex: 0x2541b2),
                           highlight: Color(hex: 0x06bee1), detail: Color(hex: 0x1768ac), title: self.rawValue)
        case .Dark:
            return ColorTheme.Base.getPalette().dark()
        case .CalmLuxury:
            return Palette(primary: Color(hex: 0xDFE5F3), secondary: Color(hex: 0x557373), tertiary: Color(hex: 0x272401),
                           highlight: Color(hex: 0xF2EFEA), detail: Color(hex: 0x0D0D0D), title: self.rawValue)
        case .DarkLuxury:
            return ColorTheme.CalmLuxury.getPalette().dark()
        case .Blue:
            return Palette(primary: Color(hex: 0x03256c), secondary: Color(hex: 0xffffff), tertiary: Color(hex: 0x2541b2),
                           highlight: Color(hex: 0x06bee1), detail: Color(hex: 0x1768ac), title: self.rawValue)
        case .DarkBlue:
            return ColorTheme.Blue.getPalette().dark()
        case .Purple:
            return Palette(primary: Color(hex: 0x10002b), secondary: Color(hex: 0xe0aaff), tertiary: Color(hex: 0x9d4edd),
                           highlight: Color(hex: 0xc77dff), detail: Color(hex: 0x3c096c), title: self.rawValue)
        case .DarkPurple:
            return ColorTheme.Purple.getPalette().dark()
        case .Red:
            return Palette(primary: Color(hex: 0x590d22), secondary: Color(hex: 0xefff0f3), tertiary: Color(hex: 0xff4d6d),
                           highlight: Color(hex: 0xffb3c1), detail: Color(hex: 0xa4133c), title: self.rawValue)
        case .DarkRed:
            return ColorTheme.Red.getPalette().dark()
        case .Green:
            return Palette(primary: Color(hex: 0x007f5f), secondary: Color(hex: 0xdddf00), tertiary: Color(hex: 0xaacc00),
                           highlight: Color(hex: 0xFFFFAD), detail: Color(hex: 0x55a630), title: self.rawValue)
        case .DarkGreen:
            return ColorTheme.Green.getPalette().dark()
        }
    }
}

struct ThemePicker: View {
    var title = "Color Scheme"
    
    @EnvironmentObject var colorSource: ColorSource
    @Binding var showing: Bool
    
    var cells: [GridItem] = Array(repeating: .init(.flexible()), count: 2)
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: cells) {
                ForEach(ColorTheme.allCases, id: \.self) { item in
                    Text(item.getPalette().title)
                        .foregroundColor(item.getPalette().primary)
                        .modifier(BaseModifier(size: .small, foreground: item.getPalette().primary,
                                               background: item.getPalette().secondary))
                        .onTapGesture {
                            showing = false
                            colorSource.colorTheme = item.rawValue
                        }
                }
            }
            .padding(.vertical)
        }
        .modifier(BasePopup())
    }
}
