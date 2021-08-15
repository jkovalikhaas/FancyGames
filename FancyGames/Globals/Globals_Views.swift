//
//  Globals_Views.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/10/21.
//

/**
 * Holds global views
 */

import SwiftUI

extension Globals {
    
    struct Header: View {
        var title: String = Globals.title
        
        var body: some View {
            Text(title)
                .font(.title)
                .bold()
            Spacer()
        }
    }
    
    struct BasePopup: View {
        var title: String = "Congratulations"
        var action: () -> ()
        
        var body: some View {
            VStack {
                Text(title)
                    .font(.title)
                Button("Reset") {
                    action()
                }
            }
            .padding()
            .background(Globals.secondaryColor)
            .modifier(RoundedBorder())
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
        var size: SizeType = Globals.SizeType.medium

        func body(content: Content) -> some View {
            content
                .frame(width: size.rawValue)
                .foregroundColor(Globals.primaryColor)
                .background(Globals.secondaryColor)
                .padding()
                .modifier(RoundedBorder())
        }
    }
}
