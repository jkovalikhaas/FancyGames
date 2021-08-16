//
//  Views.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/15/21.
//

import SwiftUI

struct Header: View {
    var title: String = Globals.title
    
    var body: some View {
        Text(title)
            .foregroundColor(Globals.primaryColor)
            .font(.title)
            .bold()
            .background(Globals.secondaryColor)
        Spacer()
    }
}

struct BasePopup: View {
    var title: String = "Congratulations"
    var action: () -> ()
    
    var body: some View {
        VStack {
            Text(title)
                .foregroundColor(Globals.primaryColor)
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
