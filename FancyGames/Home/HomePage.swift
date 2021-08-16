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
    @State private var selection: String?
    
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
        VStack {
            Header()
            ForEach(items) { item in
                NavigationLink(destination: getDestination(name: item.title), tag: String(describing: item), selection: $selection) {
                    Text(item.title)
                }
                .modifier(BaseModifier(size: .big))
                Spacer()
            }
            .id(UUID())
            Spacer()
        }
        .background(Globals.secondaryColor)
    }
}

struct HomePage: View {
    
    var body: some View {
        ZStack {
            Globals.secondaryColor.ignoresSafeArea()
            VStack {
                NavigationView {
                    HomeMenu()
                }
                .accentColor(Globals.primaryColor)
            }
        }
    }
}
