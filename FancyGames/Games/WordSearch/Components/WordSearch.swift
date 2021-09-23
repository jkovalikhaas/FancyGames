import SwiftUI

struct WordSearch: View {
    let coordSpace = "wordsearch"
    
    @EnvironmentObject var colorSource: ColorSource
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    @ObservedObject var wordController: WordController
    @ObservedObject var letters = Letters()
    @ObservedObject var timer = TimerController()
    
    @State var showPopup: Bool = false
    @State var complete: Bool = false
    @State var selected = [Int]()
    @State var size: Double = 10.0
    @State var cells = [GridItem]()
    @State var cellSize: CGFloat = 30.0
        
    func reset() {
        showPopup = false
        complete = false
        timer.reset()
        wordController.reset(size: Int(size))
        cells = Array(repeating: .init(.flexible()), count: Int(size))
        cellSize = (Globals.screenWidth * 0.8) / CGFloat(size)
        letters.createList(list: wordController.grid, size: cellSize)
    }
    
    // returns true if Selected "finds" a string
    // if true marks found word true
    func checkFound() -> Bool {
        let letterList = letters.getLetters(list: selected)
        // build word from letters
        let tempWord = letterList.map { $0.letter }.joined(separator: "")
        // check if selected word is a word in list
        if let foundWord = wordController.used.first(where: { $0.base == tempWord || $0.base == String(tempWord.reversed()) }) {
            let nums = letterList.map { $0.word }
            // checks if all nums match foundWord's index
            if !nums.filter({ !String($0).contains(String(foundWord.index)) }).isEmpty && !nums.contains(-1) {
                return false
            }
            letters.toggleFound(list: selected)
            wordController.used[foundWord.index].found = true
            if wordController.allFound() {
                timer.pause()
                showPopup = true
                complete = true
            }
            return true
        }
        return false
    }
    
    var selectDrag: some Gesture {
        DragGesture(coordinateSpace: .named(coordSpace))
            .onChanged { value in
                // Start timer
                timer.start()
                
                let startX = Int((value.startLocation.x / cellSize).rounded(.down))
                let startY = Int((value.startLocation.y / cellSize).rounded(.down))
                let startIndex = startX + startY * Int(size)
                // Return if either starting coordinate is out of bounds
                if startX < 0 || startX > Int(size) - 1 || startY < 0 || startY > Int(size) - 1 {
                    return
                }
                
                let currentX = Int((value.location.x / cellSize).rounded(.down))
                let currentY = Int((value.location.y / cellSize).rounded(.down))
                // return if any click values are out of bounds
                if currentX < 0 || currentX > Int(size) - 1 || currentY < 0 || currentY > Int(size) - 1 {
                    return
                }
                // slope from start to current
                let slope: CGFloat = abs(CGFloat(currentY - startY) / CGFloat(currentX - startX))
                
                selected = [startIndex]
                if slope == .infinity {
                    // vertical line
                    let length = Int(currentY - startY)
                    for i in 1...(abs(length)) {
                        selected.append(length > 0 ? startIndex + Int(size) * i : startIndex - Int(size) * i)
                    }
                } else if slope == 0 {
                    // horizontal line
                    let length = Int(currentX - startX)
                    for i in 1...(abs(length)) {
                        selected.append(length > 0 ? startIndex + i : startIndex - i)
                    }
                } else if (slope == 1) {
                    // diagonal line
                    let xLength = Int(currentY - startY)
                    let yLength = Int(currentX - startX)
                    for i in 1...(abs(xLength)) {
                        let rightDown = startIndex + i + Int(size) * i
                        let rightUp = startIndex + i - Int(size) * i
                        let leftDown = startIndex - i + Int(size) * i
                        let leftUp = startIndex - i - Int(size) * i
                        selected.append(xLength > 0 && yLength > 0 ? rightDown :
                                        xLength < 0 && yLength > 0 ? rightUp :
                                        xLength > 0 && yLength < 0 ? leftDown :
                                        leftUp)
                    }
                }
                letters.updateColor(list: selected, color: .Selected)
            }
            .onEnded { value in
                letters.updateColor(list: selected, color: checkFound() ? .Found : .Base)
            }
    }
    
    var body: some View {
        ZStack {
            VStack {
                Spacer()
                LazyVGrid(columns: cells, spacing: 0) {
                    ForEach(letters.letters, id: \.id) { letter in
                        letter
                    }
                }
                .aspectRatio(1.0, contentMode: .fit)
                .frame(width: nil)
                .coordinateSpace(name: coordSpace)
                .gesture(selectDrag)
                Spacer()
                WordList(words: wordController.used)
                Spacer()
            }
        }
        .onAppear {
            DispatchQueue.main.async {
                cells = Array(repeating: .init(.flexible()), count: Int(size))
                cellSize = (Globals.screenWidth * 0.8) / CGFloat(size)
                letters.createList(list: wordController.grid, size: cellSize)
            }
        }
        .onChange(of: showPopup) { _ in
            if !showPopup {
                complete = false
            }
        }
        .modifier(GameView(title: wordController.category == "All" ? wordController.category : wordController.subcategory,
                           reset: reset, timer: timer, showMenu: $showPopup, complete: $complete))
    }
}
