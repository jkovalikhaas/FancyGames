//
//  SudokuController.swift
//  FancyGames
//
//  Created by Joe Kovalik-Haas on 9/6/26.
//

import SwiftUI

enum SudokuDifficulty: String, CaseIterable, Identifiable {
    case Easy
    case Medium
    case Hard
    case Extreme
    
    var id: Self { self }
    
    func value() -> Int {
        switch self {
        case .Easy:
            return 16
        case .Medium:
            return 32
        case .Hard:
            return 48
        case .Extreme:
            return 64
        }
    }
}

struct Cell: Codable, Equatable {
    var value: Int
    var index: Int
    var starting: Int
}

class SudokuController: ObservableObject {
    var grid: [Int] = []
    var cells: [Cell] = []
    var options: [Int] = Array(1...9)
    var difficulty: SudokuDifficulty = .Easy
    
    func setUp(difficulty: SudokuDifficulty) {
        self.difficulty = difficulty
        self.grid = Array(repeating: 0, count: 81)
        let _ = buildGrid()
        grid.enumerated().forEach ({ index, value in
            cells.append(Cell(value: 0, index: index, starting: value))
        })
        removeDigits(digit: difficulty.value())
        for i in grid.indices {
            cells[i].value = grid[i]
        }
    }
    
    func removeDigits(digit: Int) {
        for _ in (0...digit) {
            if let index = grid.indices.filter({ grid[$0] != 0 }).randomElement() {
                grid[index] = 0
            }
        }
    }
    
    func buildGrid(index: Int = 0) -> Bool {
        let row: Int = index / 9
        let col: Int = index % 9
        
        if grid[index] == 0 {
            options.shuffle()
        }
        for value in options {
            if !checkNum(val: value, row: row, col: col) {
                grid[index] = value
                let temp = index + 1
                if isFullGrid() {
                    return true
                } else if buildGrid(index: temp) {
                    return true
                }
                grid[index] = 0
            }
        }
        return false
    }
    
    private func checkNum(val: Int, row: Int, col: Int) -> Bool {
        return checkRow(val: val, row: row) || checkColumn(val: val, col: col) || checkBox(val: val, row: row, col: col)
    }
    
    private func checkRow(val: Int, row: Int) -> Bool {
        let temp = grid.indices.filter { Int($0 / 9) == row }
        for i in temp {
            if grid[i] == val {
                return true
            }
        }
        return false
    }
    
    private func checkColumn(val: Int, col: Int) -> Bool {
        let temp = grid.indices.filter { Int($0 % 9) == col }
        for i in temp {
            if grid[i] == val {
                return true
            }
        }
        return false
    }
    
    private func checkBox(val: Int, row: Int, col: Int) -> Bool {
        let innerRow: Int = (row / 3) * 3
        let innerCol: Int = (col / 3) * 3
    
        for i in (innerRow...innerRow + 2) {
            for j in (innerCol...innerCol + 2) {
                let temp = i * 9 + j
                if grid[temp] == val {
                    return true
                }
            }
        }
        return false
    }
    
    private func isFullGrid() -> Bool {
        grid.filter { $0 == 0 }.isEmpty
    }
}

/**
 
     0  1  2  | 3  4  5  | 6  7  8      0
     9  10 11 | 12 13 14 | 15 16 17     1
     18 19 20 | 21 22 23 | 24 25 26     2
     27 28 29 | 30 31 32 | 33 34 35     3
     36 37 38 | 39 40 41 | 42 43 44     4
     45 46 47 | 48 49 50 | 51 52 53     5
     54 55 56 | 57 58 59 | 60 61 62     6
    
 */
