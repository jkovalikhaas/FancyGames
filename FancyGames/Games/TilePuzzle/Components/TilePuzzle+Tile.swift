//
//  ImageView.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 5/5/22.
//

import SwiftUI

enum Loc {
    case i, x, y
}

struct Tile: View, Identifiable {
    @EnvironmentObject var colorSource: ColorSource

    var id = UUID()
    var image: Image
    var index: Int
    var cellSize: CGFloat
    var blank: Bool = false
    var checked: Bool = false

    func isCorrect(_ val: Int) -> Bool {
        val == self.index
    }
    
    var body: some View {
        image
            .resizable()
            .frame(width: cellSize, height: cellSize, alignment: .center)
            .overlay(
                RoundedRectangle(cornerRadius: 2)
                    .stroke(colorSource.selectedTheme.primary, lineWidth: 1)
            )
            .opacity(blank || checked ? 0 : 1)
    }
}

extension Array where Element == Tile {
    func checked() -> [Tile] {
        var temp = self
        for i in (0..<self.count) {
            let tile = self[i]
            if !self[i].isCorrect(i) {
                temp[i] = Tile(image: tile.image, index: tile.index, cellSize: tile.cellSize, checked: true)
            }
        }
        return temp
    }
    
    mutating func conform(array: [Int]) -> [Tile] {
        return array.map({ x in
            return self.filter({$0.index == x}).first!
        })
    }
}

extension TilePuzzle {
    func blank(_ value: Loc = .i) -> Int {
        let blank = board.firstIndex(where: { $0.blank })!
        switch value {
        case .i:
            return blank
        case .x:
            return blank % Int(size)
        case .y:
            return blank / Int(size)
        }
    }
    
    func inversions() -> Int {
        var inversion = 0
        for i in 0...board.count - 2 {
            if i == blank() {
                continue
            }
            for j in (i + 1)...board.count - 1 {
                if board[i].index > board[j].index {
                    inversion += 1
                }
            }
        }
        return inversion
    }
    
    func solvable() -> Bool {
        let inversions = inversions() % 2 == 0
        if board.count % 2 != 0 {
            return !inversions
        }
        let pos = Int(size) + 1 - blank() / Int(size)
        return pos % 2 == 0 ? !inversions : inversions
    }
    
    func shuffleBoard() {
        board.shuffle()
        while solvable() {
            board.shuffle()
        }
    }
    
    func createTiles() -> [Tile] {
        var array: [Tile] = []

        for i in (0...length) {
            let x = i % Int(size)
            let y = i / Int(size)
            let subSize: CGFloat = UIImage(named: image.name)!.size.width / size
            let crop = CGRect(x: subSize * CGFloat(x), y: subSize * CGFloat(y), width: subSize, height: subSize)
            let temp = UIImage(named: image.name)!.cgImage?.cropping(to: crop)
            array.append(Tile(image: Image(uiImage: UIImage(cgImage: temp!)),
                                  index: i, cellSize: cellSize, blank: i == length))
        }
        
        return array
    }
}
