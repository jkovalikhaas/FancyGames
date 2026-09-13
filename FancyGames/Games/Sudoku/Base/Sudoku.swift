//
//  Sudoku.swift
//  FancyGames
//
//  Created by Joe Kovalik-Haas on 9/6/26.
//

import SwiftUI
import CoreData

struct MiniNum: View {
    @EnvironmentObject var colorSource: ColorSource
    
    var id = UUID()
    var cellSize: CGFloat
    var value: Int
    var isVisible: Bool = false
    var isHighlighted: Bool = false
    
    var body: some View {
        Text(text())
            .foregroundColor(isHighlighted ? colorSource.selectedTheme.highlight : colorSource.selectedTheme.primary)
            .font(.system(size: cellSize * 0.65))
            .frame(width: cellSize, height: cellSize, alignment: .center)
            .opacity(isVisible ? 1 : 0)
    }
    
    func text() -> String {
        value == 0 ? " " : String(value)
    }
}

struct MiniBox: View {
    @EnvironmentObject var colorSource: ColorSource
    
    var id = UUID()
    var cellSize: CGFloat
    var minis: [MiniNum] = []
    
    init(boxSize: CGFloat) {
        self.cellSize = boxSize / 3
        self.minis = Array(1...9).map({
            MiniNum(cellSize: self.cellSize, value: $0)
        })
    }
    
    func isEmpty() -> Bool {
        minis.filter { $0.value != 0 }.isEmpty
    }
    
    var body: some View {
        LazyVGrid(columns: Array(repeating: .init(.fixed(cellSize), spacing: 0), count: 3), spacing: 0) {
            ForEach(minis.map { mini in
                mini
            }, id: \.id) { mini in
                mini
            }
        }
    }
}

struct Box: View {
    @EnvironmentObject var colorSource: ColorSource
    
    var id = UUID()
    var value: Int
    var index: Int
    var starting: Int
    var cellSize: CGFloat
    var isEditable: Bool
    var miniBox: MiniBox
    var isInvalid: Bool = false
    var isSelected: Bool = false
    var isHighlighted: Bool = false
    var onClick: (_ index: Int) -> Void
    
    init(value: Int, index: Int, starting: Int, cellSize: CGFloat, onClick: @escaping (_ index: Int) -> Void) {
        self.value = value
        self.index = index
        self.starting = starting
        self.cellSize = cellSize
        self.isEditable = value == 0
        self.miniBox = MiniBox(boxSize: cellSize)
        self.onClick = onClick
    }
    
    mutating func toggleMiniBox(boxIndex: Int) {
        if boxIndex == 0 || value != 0 { return }
        miniBox.minis[boxIndex - 1].isVisible.toggle()
    }
    
    mutating func highlightMiniBox(boxValue: Int) {
        miniBox.minis = miniBox.minis.map({ mini in
            var temp = mini
            temp.isHighlighted = boxValue == temp.value
            return temp
        })
    }
    
    var body: some View {
        ZStack {
            Group {
                if value == 0 && !miniBox.isEmpty() {
                    miniBox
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
                } else {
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
        }
    }
    
    func getBackground() -> Color {
        if isInvalid {
            return colorSource.selectedTheme.error
        } else if isSelected {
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
    @State var pencilSelected: Bool = false
    
    @State var showPopup: Bool = false
    @State var complete: Bool = false
    @State var hidingTimer: Bool = false
    
    let boardSize = Globals.screenWidth * 0.9
    var difficulty: SudokuDifficulty = .Easy
    var oldTime: Double = -1.0
    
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
                cellSize: cellSize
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
                HStack {
                    Image(systemName: "eraser")
                        .frame(width: cellSize, height: cellSize, alignment: .center)
                        .foregroundColor(colorSource.selectedTheme.primary)
                        .onTapGesture {
                            selectNum(value: 0)
                        }
                    Image(systemName: "pencil")
                        .frame(width: cellSize, height: cellSize, alignment: .center)
                        .foregroundColor(pencilSelected ? colorSource.selectedTheme.highlight : colorSource.selectedTheme.primary)
                        .onTapGesture {
                            pencilSelected.toggle()
                        }
                }
                Spacer()
            }
        }
        .onAppear {
            DispatchQueue.main.async {
                if oldTime > 0 {
                    timer.setTime(time: oldTime)
                }
                cellSize = boardSize / 9
                self.sudokuController.setUp(difficulty: difficulty)
                self.startingBoard = sudokuController.cells
                self.boxes = startingBoard.enumerated().map({ index, element in
                    Box(
                        value: element.value,
                        index: index,
                        starting: element.starting,
                        cellSize: cellSize
                    ) { selectedIndex in
                        selectBox(index: selectedIndex)
                    }
                })
                self.numbers = (1...9).map({ i in
                    Num(value: i, cellSize: cellSize * 0.8) { num in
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
            if !timer.isPlaying {
                timer.start()
            }
            if boxes[selected].isEditable {
                if pencilSelected {
                    boxes[selected].toggleMiniBox(boxIndex: value)
                } else {
                    boxes[selected].value = value
                }
            }
            if boxes[selected].starting == value || value == 0 {
                if !pencilSelected {
                    boxes[selected].isInvalid = false
                    checkComplete()
                }
                highlightBoxes(selected: boxes[selected])
            } else if !pencilSelected {
                boxes[selected].isInvalid = true
            }
        }
    }
    
    func highlightBoxes(selected: Box) {
        boxes = boxes.map { box in
            var temp = box
            if selected.isInvalid {
                temp.isHighlighted = false
            } else {
                let isRow = selected.index / 9 == box.index / 9 && selected.value != 0
                let isCol = selected.index % 9 == box.index % 9 && selected.value != 0
                temp.isHighlighted = !temp.isSelected && temp.value == selected.value && temp.value != 0 || isRow || isCol
                temp.highlightMiniBox(boxValue: selected.value)
            }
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
