//
//  Letter.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/13/21.
//

import SwiftUI

enum ColorType {
    case Base, Selected, Found
    
    func toColor(palette: Palette) -> Color {
        switch self {
        case .Base:
            return palette.secondary
        case .Selected:
            return palette.detail
        case .Found:
            return palette.highlight
        }
    }
}

struct Letter: View, Identifiable {
    @EnvironmentObject var colorSource: ColorSource
    @State var color: ColorType = .Base
    var id = UUID()
    var letter: String
    var size: CGFloat
    var word: Int
    var found: Bool = false
    var radius: CGFloat = 4
    
    func setColor(color: ColorType) {
        self.color = color
    }
    
    var body: some View {
        RoundedRectangle(cornerRadius: radius)
            .fill(color.toColor(palette: colorSource.selectedTheme))
            .frame(width: size, height: size, alignment: .center)
            .overlay(
                RoundedRectangle(cornerRadius: radius)
                    .stroke(colorSource.selectedTheme.primary, lineWidth: 1)
                    .overlay(
                        Text(letter.uppercased())
                            .foregroundColor(colorSource.selectedTheme.primary)
                            .font(.system(size: size * 0.6))
                    )
            )
    }
}

class Letters: ObservableObject {
    @Published var letters = [Letter]()
    
    // creates list of Letters based on [String], for all empty Strings add a random letter
    func createList(list: [String], size: CGFloat) {
        letters = list.map { x in
            if x.isEmpty {
                return Letter(letter: Globals.randomLetter(), size: size, word: -1)
            } else {
                var temp = x
                let letter = String(temp.removeFirst()).uppercased()
                if temp.first == "0" {
                    temp.removeFirst()
                    temp.append("0")
                }
                return Letter(letter: letter, size: size, word: Int(String(temp))!)
            }
        }
    }
    
    func createList(list: [LetterSave], size: CGFloat) {
        letters = list.map { x in
            return Letter(letter: x.unwrapedLetter, size: size, word: x.unwrappedWord, found: x.found)
        }
        let foundList = list.filter({ $0.found }).map({ Int($0.index) })
        updateColor(list: foundList, color: .Found)
    }
    
    func initLetters(list: [String], size: CGFloat) {
        createList(list: list, size: size)
    }
    
    func getLetters() -> [String] {
        return letters.map { $0.letter }
    }
    
    func getLetters(list: [Int]) -> [Letter] {
        return list.map { letters[$0] }
    }
    
    func toggleFound(list: [Int]) {
        for i in list {
            letters[i].found = true
        }
    }
    
    func reset() {
        for x in 0..<self.letters.count {
            let temp = self.letters[x]
            letters[x] = Letter(color: .Base, letter: temp.letter, size: temp.size, word: temp.word, found: false)
        }
    }
    
    func updateColor(list: [Int], color: ColorType = .Base) {
        for x in 0..<self.letters.count {
            let temp = self.letters[x]
            var tempColor = temp.color
            if list.contains(x) {
                tempColor = temp.found && color != .Selected ? .Found : color
            } else if temp.color == .Selected {
                tempColor = temp.found ? .Found : .Base
            }
            letters[x] = Letter(color: tempColor, letter: temp.letter, size: temp.size, word: temp.word, found: temp.found)
        }
    }
}
