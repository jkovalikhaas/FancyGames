//
//  GameView.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 9/2/21.
//

import SwiftUI

enum Options: String, CaseIterable {
    case NewPuzzle = "New Puzzle"
    case Reset = "Reset"
}

struct GameView: ViewModifier {
    @EnvironmentObject var colorSource: ColorSource
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    var title: String
    var reset: () -> ()
    var timer: TimerController
    var label = "Menu"
    
    @Binding var showMenu: Bool
    @Binding var complete: Bool
    
    func body(content: Content) -> some View {
        ZStack {
            colorSource.selectedTheme.secondary.ignoresSafeArea()
            VStack {
                HStack {
                    Button {
                        timer.pause()
                        showMenu = true
                    } label: {
                        Text(label)
                            .foregroundColor(colorSource.selectedTheme.primary)
                    }
                    Spacer()
                    Text(title)
                        .font(.title)
                        .foregroundColor(colorSource.selectedTheme.primary)
                    Spacer()
                    Text("hold")
                        .hidden()
                }
                .padding(.horizontal)
                Spacer()
                Text("Timer \(timer.getTime())")
                    .foregroundColor(colorSource.selectedTheme.primary)
                content
            }
        }
        .navigationBarHidden(true)
        .navigationBarBackButtonHidden(true)
        .popover(isPresented: $showMenu) {
            VStack {
                Spacer()
                if complete {
                    Text("Time \(timer.getTime())")
                        .padding(.bottom)
                        .foregroundColor(colorSource.selectedTheme.primary)
                }
                ForEach(Options.allCases, id: \.self) { item in
                    Button {
                        showMenu = false
                        complete = false
                        switch item {
                        case .NewPuzzle:
                            self.presentationMode.wrappedValue.dismiss()
                        case .Reset:
                            reset()
                        }
                    } label: {
                        Text(item.rawValue)
                            .foregroundColor(colorSource.selectedTheme.primary)
                            .modifier(BaseModifier())
                    }
                }
                Spacer()
            }
            .modifier(BasePopup(title: complete ? "Congratulations" : label))
        }
    }
}
