//
//  GenerateGrid.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/13/21.
//

import SwiftUI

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
            let letter = String(Array(word.base)[i])
            // checks interect with other words
            if grid[index] != "" && !grid[index].contains(letter) {
                return nil
            } else {
                // Adds letter to grid
                // Appends the word index, this will be used to catch cases where wordsearch contains i.e. Hog and Hedgehog
                if grid[index].contains(letter) {
                    temp[index].append(String(word.index))
                } else {
                    temp[index] = "\(letter)\(word.index)"
                }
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
