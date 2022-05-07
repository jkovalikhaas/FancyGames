//
//  TilePuzzle.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 5/5/22.
//

import SwiftUI
import CoreData

struct TilePuzzle: View {
    var coordSpace = "tilepuzzle"

    @EnvironmentObject var colorSource: ColorSource
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @Environment(\.managedObjectContext) internal var managedObject
    
    @ObservedObject var timer = TimerController()
    
    @State var showPopup: Bool = false
    @State var complete: Bool = false
    @State var size: Double = 3.0
    @State var moves: Int = 0
    @State var cells = [GridItem]()
    @State var cellSize: CGFloat = 30.0
    @State var length = 9
    @State var board: [Tile] = []
    @State var image = "Pets0"
    
    var oldTime: Double = -1.0

    func reset() {
        
    }
    
    var body: some View {
        ZStack {
            Spacer()
            ZStack {
                LazyVGrid(columns: cells, spacing: 0) {
                    ForEach(board, id: \.id) { tile in
                        tile
                    }
                }
                .aspectRatio(1.0, contentMode: .fit)
                .frame(width: nil)
                .opacity(complete ? 0 : 1)
                .coordinateSpace(name: coordSpace)
                .gesture(tileDrag)
                Image(image)
                    .resizable()
                    .frame(width: Globals.screenWidth * 0.8, height: Globals.screenWidth * 0.8, alignment: .center)
                    .opacity(complete ? 1 : 0)
            }
                .modifier(Centered())
            Spacer()
        }
        .onAppear {
            DispatchQueue.main.async {
                if oldTime > 0 {
                    timer.setTime(time: oldTime)
                }
                cells = Array(repeating: .init(.flexible()), count: Int(size))
                cellSize = (Globals.screenWidth * 0.8) / CGFloat(size)
                length = Int(size * size) - 1
                board = createTiles()
                shuffleBoard()
            }
        }
        .modifier(GameView(title: "Tile", reset: reset,
                           timer: timer, showMenu: $showPopup, complete: $complete))
    }
}
