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
    var word: Int = -1
    
    var body: some View {
        RoundedRectangle(cornerRadius: 4)
            .stroke(Globals.primaryColor, lineWidth: 1)
            .background(color.toColor())
            .frame(width: size, height: size, alignment: .center)
            .overlay(
                Text(letter.uppercased())
                    .font(.body)
            )
    }
}

class Letters: ObservableObject {
    @Published var letters = [Letter]()
    
    func createList(list: [String], size: CGFloat) -> [Letter] {
        return list.map { x in
            return x.isEmpty ? Letter(letter: Globals.randomLetter(), size: size) :
                Letter(letter: String(x.first!).uppercased(), size: size, word: Int(String(x.last!))!)
        }
    }
    
    func getLetters() -> [String] {
        return letters.map { $0.letter }
    }
    
    func updateColor(list: [Int], color: ColorType = .Base) {
        for x in 0..<self.letters.count {
            let temp = self.letters[x]
            if list.contains(x) {
                self.letters[x] = Letter(color: color, letter: temp.letter, size: temp.size)
            } else if temp.color == .Selected {
                self.letters[x] = Letter(color: .Base, letter: temp.letter, size: temp.size)
            } else {
                self.letters[x] = temp
            }
        }
    }
}
