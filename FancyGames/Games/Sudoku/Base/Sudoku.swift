//
//  Sudoku.swift
//  FancyGames
//
//  Created by Joe Kovalik-Haas on 9/6/26.
//

import SwiftUI
import CoreData

struct Box: View {
    var body: some View {
        
    }
}

struct Sudoku: View {
    let coordSpace = "sudoku"
    
    @EnvironmentObject var colorSource: ColorSource
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @Environment(\.managedObjectContext) internal var managedObject

    @ObservedObject var sudokuController: SudokuController
    @ObservedObject var timer = TimerController()
    
    @State var showPopup: Bool = false
    @State var complete: Bool = false
    @State var hidingTimer: Bool = false
    
    func save() {
        
    }
    
    func reset() {
        
    }
    
    var body: some View {
        ZStack {
            VStack {
                
            }
        }
        .onAppear {
            
        }
        .onChange(of: showPopup) {
            if showPopup {
                save()
            }
        }
        .modifier(GameView(title: "Sudoku", reset: reset, timer: timer,
                           showMenu: $showPopup, complete: $complete, hiding: $hidingTimer))
    }
}
