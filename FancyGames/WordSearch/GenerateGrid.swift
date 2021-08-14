//
//  GenerateGrid.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/13/21.
//

import SwiftUI

enum Direction: CaseIterable {
    case Up, Down, Left, Right, LeftUp, LeftDown, RightUp, RightDown
    
    func getDirection(size: Int, i: Int) -> Int {
        switch self {
        case .Up:
            return -(size * i)
        case .Down:
            return size * i
        case .Left:
            return -i
        case .Right:
            return i
        case .LeftUp:
            return -i - size * i
        case .LeftDown:
            return -i + size * i
        case .RightUp:
            return i - size * i
        case .RightDown:
            return i + size * i
        }
    }
    
    func toString() -> String {
        return String(describing: self)
    }
}

struct Node: Identifiable, Equatable {
    var word: Word
    var grid: [String]
    var dirs: [Direction]
    var positions: [Int]
    var id = UUID()
    
    init(word: Word, size: Int, grid: [String] = []) {
        self.word = word
        self.grid = grid.isEmpty ? Array(repeating: "", count: size * size) : grid
        self.dirs = Direction.allCases.shuffled()
        self.positions = Array(0...size * size - 1).shuffled()
    }
}

class Nodes: ObservableObject {
    @Published var list = [Node]()
    
    func indexOf(node: Node) -> Int {
        return list.firstIndex { $0.id == node.id }!
    }
    
    func append(_ node: Node) {
        list.append(node)
    }
    
    func removeLast() {
        list.removeLast()
    }
    
    func shuffleDirs(node: Node) {
        let index = indexOf(node: node)
        list[index].dirs = Direction.allCases.shuffled()
    }
    
    func popDir(node: Node) -> Direction {
        let index = indexOf(node: node)
        let dir = list[index].dirs.popLast()
        return dir!
    }
    
    func removePos(node: Node) {
        let index = indexOf(node: node)
        list[index].positions.removeLast()
    }
}

struct GridGenerator {
    @ObservedObject var stack = Nodes()
    var words = [Word]()
    var finalGrid: [String]
    var size: Int
    
    init(words: [Word], size: Int) {
        self.words = words
        self.size = size
        finalGrid = []
        stack.list = [Node(word: self.words.removeFirst(), size: self.size)]
        createGrid()
    }
    
    func placeWord(grid: [String], word: Word, start: Int, dir: Direction) -> [String]? {
        var temp = grid
        let dirStr = dir.toString()
        let x: Int = start % size;
        let y: Int = Int(CGFloat(start / size).rounded(.down))

        // check for edge overflow
        if dirStr.lowercased().contains("up") && y < word.length { return nil }
        if dirStr.lowercased().contains("down") && y > size - word.length { return nil }
        if dirStr.lowercased().contains("left") && x < word.length { return nil }
        if dirStr.lowercased().contains("right") && x > size - word.length { return nil }
        
        for i in 0..<word.length {
            let index = start + dir.getDirection(size: size, i: i)
            let letter = String(Array(word.name)[i])
            // checks interect with other words
            if grid[index] != "" && grid[index] != letter {
                return nil
            } else {
                temp[index] = "\(letter)\(word.index)"
            }
        }

        return temp
    }
    
    mutating func createGrid() {
        while (true) {
            if let current = stack.list.last {
                // no more directions, reset dirs at new position
                if current.dirs.isEmpty {
                    stack.removePos(node: current)
                    stack.shuffleDirs(node: current)
                }
                // no possible positions for this word
                if current.positions.isEmpty {
                    words.append(current.word)
                    stack.removeLast()
                } else {
                    if let temp = placeWord(grid: current.grid, word: current.word,
                                            start: current.positions.last!, dir: stack.popDir(node: current)) {
                        if words.isEmpty {
                            // all words placed
                            finalGrid = temp
                            break
                        } else {
                            stack.append(Node(word: words.popLast()!, size: size, grid: temp))
                        }
                    }
                }
            } else {
                // was unable to place list of words
                break
            }
        }
    }
}
