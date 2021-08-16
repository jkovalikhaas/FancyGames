//
//  ViewModifiers.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/16/21.
//

import SwiftUI

struct BaseNavBar: ViewModifier {
    var title: String
    
    func body(content: Content) -> some View {
        content
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(title)
                        .foregroundColor(Globals.primaryColor)
                        .font(.title.bold())
                        .accessibilityAddTraits(.isHeader)
                }
            }
    }
}

struct BaseView: ViewModifier {
    var title: String
    
    func body(content: Content) -> some View {
        ZStack {
            Globals.secondaryColor.ignoresSafeArea()
            content
                .modifier(BaseNavBar(title: title))
        }
    }
}

struct RoundedBorder: ViewModifier {
    var radius: CGFloat = 20
    var width: CGFloat = 2
    
    func body(content: Content) -> some View {
        content
            .overlay(
                RoundedRectangle(cornerRadius: radius)
                    .stroke(Globals.primaryColor, lineWidth: width)
            )
    }
}

struct BaseModifier: ViewModifier {
    var size: Globals.SizeType = Globals.SizeType.medium

    func body(content: Content) -> some View {
        content
            .frame(width: size.rawValue)
            .foregroundColor(Globals.primaryColor)
            .background(Globals.secondaryColor)
            .padding()
            .modifier(RoundedBorder())
    }
}
