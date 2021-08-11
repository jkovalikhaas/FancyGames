//
//  ContentView.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/6/21.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @State var primaryColor: Color = Color.black
    @State var secondaryColor: Color = Color.white
    
    var body: some View {
        Text("Hello There").foregroundColor(primaryColor)
        ColorPicker("Primary", selection: $primaryColor)

    }
}
