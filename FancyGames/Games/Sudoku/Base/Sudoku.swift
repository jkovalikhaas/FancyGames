//
//  Sudoku.swift
//  FancyGames
//
//  Created by Joe Kovalik-Haas on 9/6/26.
//

import SwiftUI
import CoreData

struct Box: View {
    @EnvironmentObject var colorSource: ColorSource
    
    var id = UUID()
    var value: Int
    var index: Int
    var starting: Int
    var cellSize: CGFloat
    var isEditable: Bool
    var isSelected: Bool = false
    var isHighlighted: Bool = false
    var onClick: (_ index: Int) -> Void
    
    var body: some View {
        ZStack {
            Text(text())
                .frame(width: cellSize, height: cellSize, alignment: .center)
                .fontWeight(isEditable ? Font.Weight.bold : Font.Weight.regular)
                .foregroundColor(isEditable ? colorSource.selectedTheme.highlight : colorSource.selectedTheme.primary)
                .background(getBackground())
                .overlay(
                    Rectangle()
                        .stroke(colorSource.selectedTheme.primary, lineWidth: 1)
                )
                .onTapGesture {
                    onClick(index)
                }
        }
    }
    
    func getBackground() -> Color {
        if isSelected {
            return colorSource.selectedTheme.tertiary
        } else if isHighlighted {
            return colorSource.selectedTheme.detail
        } else {
            return colorSource.selectedTheme.secondary
        }
    }
    
    func text() -> String {
        value == 0 ? " " : String(value)
    }
}

struct Num: View {
    @EnvironmentObject var colorSource: ColorSource
    
    var id = UUID()
    var value: Int
    var cellSize: CGFloat
    var onClick: (_ value: Int) -> Void
    
    var body: some View {
        Text(String(value))
            .frame(width: cellSize, height: cellSize, alignment: .center)
            .foregroundColor(colorSource.selectedTheme.primary)
            .onTapGesture {
                onClick(value)
            }
    }
}

struct Sudoku: View {
    let coordSpace = "sudoku"
    
    @EnvironmentObject var colorSource: ColorSource
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @Environment(\.managedObjectContext) internal var managedObject

    @ObservedObject var sudokuController = SudokuController()
    @ObservedObject var timer = TimerController()
    
    @State var cellSize: CGFloat = 30.0
    @State var startingBoard: [Cell] = []
    @State var boxes: [Box] = []
    @State var numbers: [Num] = []
    
    @State var showPopup: Bool = false
    @State var complete: Bool = false
    @State var hidingTimer: Bool = false
    
    let boardSize = Globals.screenWidth * 0.9
    
    func save() {
        
    }
    
    func reset() {
        showPopup = false
        complete = false
        timer.reset()
        self.boxes = startingBoard.enumerated().map({ index, element in
            Box(
                value: element.value,
                index: index,
                starting: element.starting,
                cellSize: cellSize,
                isEditable: element.value == 0
            ) { selectedIndex in
                selectBox(index: selectedIndex)
            }
        })
    }
    
    func checkComplete() {
        if boxes.map({ $0.value }) == startingBoard.map({ $0.starting }) {
            showPopup = true
            complete = true
            timer.pause()
        }
    }
    
    var body: some View {
        ZStack {
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Text("Timer: \(timer.getTime())")
                        .foregroundColor(colorSource.selectedTheme.primary)
                }
                .opacity(hidingTimer ? 0 : 1)
                .padding(.horizontal)
                Spacer()
                LazyVGrid(columns: Array(repeating: .init(.fixed(cellSize), spacing: 0), count: 9), spacing: 0) {
                    ForEach(boxes.map { box in
                        box
                    }, id: \.id) { box in
                        box
                    }
                }
                .aspectRatio(1.0, contentMode: .fit)
                .frame(width: boardSize, height: boardSize)
                .overlay(sudokuGridLines)
                .coordinateSpace(name: coordSpace)
                .modifier(Centered())
                LazyVGrid(columns: Array(repeating: .init(.fixed(cellSize), spacing: 0), count: 9), spacing: 0) {
                    ForEach(numbers.map { num in
                        num
                    }, id: \.id) { num in
                        num
                    }
                }
                Spacer()
            }
        }
        .onAppear {
            DispatchQueue.main.async {
                cellSize = boardSize / 9
                self.sudokuController.setUp()
                self.startingBoard = sudokuController.cells
                self.boxes = startingBoard.enumerated().map({ index, element in
                    Box(
                        value: element.value,
                        index: index,
                        starting: element.starting,
                        cellSize: cellSize,
                        isEditable: element.value == 0
                    ) { selectedIndex in
                        selectBox(index: selectedIndex)
                    }
                })
                self.numbers = (1...9).map({ i in
                    Num(value: i, cellSize: cellSize) { num in
                        selectNum(value: num)
                    }
                })
                save()
            }
        }
        .onChange(of: showPopup) {
            if showPopup {
                save()
            }
        }
        .modifier(GameView(title: "Sudoku", reset: reset, timer: timer,
                           showMenu: $showPopup, complete: $complete, hiding: $hidingTimer))
    }
    
    func selectBox(index: Int) {
        if let selected = getSelectedIndex() {
            boxes[selected].isSelected = false
        }
        boxes[index].isSelected = true
        highlightBoxes(selected: boxes[index])
    }
    
    func selectNum(value: Int) {
        if let selected = getSelectedIndex() {
            if boxes[selected].isEditable {
                boxes[selected].value = value
            }
            highlightBoxes(selected: boxes[selected])
            checkComplete()
        }
    }
    
    func highlightBoxes(selected: Box) {
        boxes = boxes.map { box in
            var temp = box
            let isRow = selected.index / 9 == box.index / 9
            let isCol = selected.index % 9 == box.index % 9
            temp.isHighlighted = !temp.isSelected && temp.value == selected.value && temp.value != 0 || isRow || isCol
            return temp
        }
    }
    
    func getSelectedIndex() -> Int? {
        let selected = boxes.filter { $0.isSelected }.first?.index
        return selected
    }
    
    private var sudokuGridLines: some View {
        ZStack {
            ForEach(0...3, id: \.self) { index in
                Rectangle()
                    .fill(colorSource.selectedTheme.primary)
                    .frame(width: 3, height: boardSize)
                    .offset(x: CGFloat(index) * cellSize * 3 - boardSize / 2)
                Rectangle()
                    .fill(colorSource.selectedTheme.primary)
                    .frame(width: boardSize, height: 3)
                    .offset(y: CGFloat(index) * cellSize * 3 - boardSize / 2)
            }
        }
    }
}
