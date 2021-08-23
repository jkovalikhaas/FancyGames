//
//  HomePage.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/9/21.
//

/**
 * Home Page
 */

import SwiftUI
import CoreData

struct Test: View {
    var text: String

    var body: some View {
        Text(text.capitalized)
    }
}

struct HomeMenu: View {
    @EnvironmentObject var colorSource: ColorSource
    
    @State private var selection: String?
    @State private var showColor: Bool = false
    
    var items: [Globals.BaseIterator]
    
    enum names: String, CaseIterable {
        case Games = "Games"
        case Profile = "Profile"
        case Settings = "Settings"
    }
    
    init() {
        items = Globals.createIterable(array: names.allCases.map { $0.rawValue })
    }
    
    func getDestination(name: String) -> some View {
        switch name {
        case names.Games.rawValue:
            return AnyView(WordSearchContainer())
        case names.Profile.rawValue:
            return AnyView(Test(text: name))
        case names.Settings.rawValue:
            return AnyView(Test(text: name))
        default:
            return AnyView(Test(text: name))
        }
    }
    
    var body: some View {
        ZStack {
            colorSource.selectedTheme.secondary.ignoresSafeArea()
            VStack {
                Header()
                Text("Theme")
                    .foregroundColor(colorSource.selectedTheme.primary)
                    .modifier(BaseModifier(size: .small))
                    .onTapGesture {
                        showColor = true
                    }
                ForEach(items) { item in
                    NavigationLink(destination: getDestination(name: item.title), tag: String(describing: item), selection: $selection) {
                        Text(item.title)
                            .foregroundColor(colorSource.selectedTheme.primary)
                            .modifier(BaseModifier())
                    }
                    Spacer()
                }
                .id(UUID())
                Spacer()
            }
            .background(colorSource.selectedTheme.secondary)
        }
        .popover(isPresented: $showColor) {
            ThemePicker(showing: $showColor)
        }
    }
}

struct HomePage: View {
    @EnvironmentObject var colorSource: ColorSource
    
    var body: some View {
        NavigationView {
            HomeMenu()
        }
        .navigationBarColor(UIColor(colorSource.selectedTheme.secondary), UIColor(colorSource.selectedTheme.primary))
    }
}
