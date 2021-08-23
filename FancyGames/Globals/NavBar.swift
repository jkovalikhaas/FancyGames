//
//  NavBar.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/15/21.
//

import SwiftUI

extension View {
    func navigationBarColor(_ backgroundColor: UIColor?, _ foregroundColor: UIColor?) -> some View {
        self.modifier(NavigationBarModifier(backgroundColor: backgroundColor, foregroundColor: foregroundColor))
    }
}

struct NavigationBarModifier: ViewModifier {
    var backgroundColor: UIColor?
    var foregroundColor: UIColor?
    
    init(backgroundColor: UIColor?, foregroundColor: UIColor?) {
        self.backgroundColor = backgroundColor
        self.foregroundColor = foregroundColor
        
        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.backgroundColor = .clear
        appearance.titleTextAttributes = [.foregroundColor: foregroundColor!]
        appearance.largeTitleTextAttributes = [.foregroundColor: foregroundColor!]
        
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        UINavigationBar.appearance().tintColor = self.foregroundColor
        UINavigationBar.appearance().barTintColor = self.foregroundColor
    }
    
    func body(content: Content) -> some View {
        ZStack {
            content
            VStack {
                GeometryReader { geometry in
                    Color(self.backgroundColor ?? .clear)
                        .frame(height: geometry.safeAreaInsets.top)
                        .edgesIgnoringSafeArea(.top)
                    Spacer()
                }
            }
            .accentColor(Color(self.foregroundColor ?? .clear))
        }
    }
}
