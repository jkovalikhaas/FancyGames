//
//  WordSearchNode.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/14/21.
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
