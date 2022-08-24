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
    
    @FetchRequest(sortDescriptors: []) var saves: FetchedResults<TilePuzzleSave>
    @FetchRequest(sortDescriptors: []) var stats: FetchedResults<TilePuzzleStats>
    @FetchRequest(sortDescriptors: []) var imageCatalog: FetchedResults<ImageCatalog>
    @FetchRequest(sortDescriptors: []) var wordSearch: FetchedResults<WordSearchSave>
    
    @ObservedObject var timer = TimerController()
    @GestureState var isPressing = false
    
    @State var showPopup: Bool = false
    @State var complete: Bool = false
    @State var showing: Bool = false
    @State var checking: Bool = false
    @State var hidingTimer: Bool = false
    
    @State var size: Double = 3.0
    @State var cells = [GridItem]()
    @State var cellSize: CGFloat = 30.0
    @State var length = 9
    
    @State var board: [Tile] = []
    @State var startBoard: [Tile] = []
    @State var image = ImageOption()
    @State var moves: Int = 0
    
    var oldTime: Double = -1.0
    let boardSize = Globals.screenWidth * 0.9
    
    @State var intBoard: [Int] = []
    @State var intStart: [Int] = []
    
    func reset() {
        showPopup = false
        complete = false
        timer.reset()
        moves = 0
        board = startBoard
    }
    
    func checkComplete() {
        if board.map({$0.index}) == Array(0...length) {
            showPopup = true
            complete = true
            timer.pause()
            setStats()
        }
    }
    
    var body: some View {
        ZStack {
            VStack {
                Spacer()
                HStack {
                    Text("Moves: \(moves)")
                        .foregroundColor(colorSource.selectedTheme.primary)
                    Spacer()
                    Text("Timer: \(timer.getTime())")
                        .foregroundColor(colorSource.selectedTheme.primary)
                }
                .opacity(hidingTimer ? 0 : 1)
                .padding(.horizontal)
                Spacer()
                ZStack {
                    LazyVGrid(columns: cells, spacing: 0) {
                        ForEach(checking ? board.checked() : board, id: \.id) { tile in
                            tile
                        }
                    }
                    .aspectRatio(1.0, contentMode: .fit)
                    .frame(width: nil)
                    .opacity(complete || showing ? 0 : 1)
                    .coordinateSpace(name: coordSpace)
                    .gesture(tileDrag)
                    image.image
                        .resizable()
                        .frame(width: boardSize, height: boardSize, alignment: .center)
                        .overlay(
                            RoundedRectangle(cornerRadius: 2)
                                .stroke(colorSource.selectedTheme.primary, lineWidth: 1)
                        )
                        .opacity(complete || showing ? 1 : 0)
                }
                .modifier(Centered())
                Spacer()
                HStack {
                    Text("Check")
                        .foregroundColor(colorSource.selectedTheme.primary)
                        .modifier(BaseModifier(size: .small))
                        .onTapGesture {
                            if showing {
                                return
                            }
                            self.checking.toggle()
                        }
                    Spacer()
                    Text("Show")
                        .foregroundColor(colorSource.selectedTheme.primary)
                        .modifier(BaseModifier(size: .small))
                        .onTapGesture {
                            if checking {
                                return
                            }
                            self.showing.toggle()
                        }
                }
                .opacity(complete ? 0 : 1)
                .padding(.horizontal)
                Spacer()
            }
        }
        .onAppear {
            DispatchQueue.main.async {
                if oldTime > 0 {
                    timer.setTime(time: oldTime)
                }
                cells = Array(repeating: .init(.flexible()), count: Int(size))
                cellSize = boardSize / CGFloat(size)
                length = Int(size * size) - 1
                board = createTiles()
                if intBoard.isEmpty {
                    shuffleBoard()
                    startBoard = board
                } else {
                    board = board.conform(array: intBoard)
                    startBoard = board.conform(array: intStart)
                }
                wordSearch.forEach(managedObject.delete)
                save()
            }
        }
        .onChange(of: showPopup) { _ in
            if showPopup {
                save()
            }
        }
        .modifier(GameView(title: image.category, reset: reset, timer: timer,
                           showMenu: $showPopup, complete: $complete, hiding: $hidingTimer))
    }
}
