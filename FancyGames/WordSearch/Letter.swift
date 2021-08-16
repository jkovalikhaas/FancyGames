//
//  Letter.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/13/21.
//

import SwiftUI

enum ColorType {
    case Base, Selected, Found
    
    func toColor() -> Color {
        switch self {
        case .Base:
            return Globals.secondaryColor
        case .Selected:
            return Color.gray
        case .Found:
            return Color.red
        }
    }
}

struct Letter: View, Identifiable {
    @State var color: ColorType = .Base
    var id = UUID()
    var letter: String
    var size: CGFloat
    var word: Int
    var found: Bool = false
    
    var body: some View {
        RoundedRectangle(cornerRadius: 4)
            .stroke(Globals.primaryColor, lineWidth: 1)
            .background(color.toColor())
            .frame(width: size, height: size, alignment: .center)
            .overlay(
                Text(letter.uppercased())
                    .foregroundColor(.black)
                    .font(.body)
            )
    }
}

class Letters: ObservableObject {
    @Published var letters = [Letter]()
    
    // creates list of Letters based on [String], for all empty Strings add a random letter
    func createList(list: [String], size: CGFloat) -> [Letter] {
        return list.map { x in
            if x.isEmpty {
                return Letter(letter: Globals.randomLetter(), size: size, word: -1)
            } else {
                return Letter(letter: String(x.first!).uppercased(), size: size, word: Int(String(x.last!))!)
            }
        }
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
    
    func updateColor(list: [Int], color: ColorType = .Base) {
        for x in 0..<self.letters.count {
            let temp = self.letters[x]
            if list.contains(x) {
                let color = temp.found && color != .Selected ? .Found : color
                self.letters[x] = Letter(color: color, letter: temp.letter, size: temp.size, word: temp.word, found: temp.found)
            } else if temp.color == .Selected {
                let color: ColorType = temp.found ? .Found : .Base
                self.letters[x] = Letter(color: color, letter: temp.letter, size: temp.size, word: temp.word, found: temp.found)
            } else {
                self.letters[x] = temp
            }
        }
    }
}
