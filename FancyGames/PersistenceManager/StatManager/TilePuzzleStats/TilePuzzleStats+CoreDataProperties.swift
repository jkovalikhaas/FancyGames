//
//  TilePuzzleStats+CoreDataProperties.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 5/10/22.
//
//

import Foundation
import CoreData


extension TilePuzzleStats {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<TilePuzzleStats> {
        return NSFetchRequest<TilePuzzleStats>(entityName: "TilePuzzleStats")
    }

    @NSManaged public var bestTimes: [Double]?
    @NSManaged public var lowestMoves: [Int]?
    @NSManaged public var totalMoves: [Int]?
    @NSManaged public var totals: [Int]?
    @NSManaged public var totalTimes: [Double]?

    public var unwrappedTotals: [Int] {
        totals ?? Array(repeating: 0, count: 4)
    }
    
    public var unwrappedTotalMoves: [Int] {
        totalMoves ?? Array(repeating: 0, count: 4)
    }
    
    public var unwrappedLowestMoves: [Int] {
        lowestMoves ?? Array(repeating: 0, count: 4)
    }
    
    public var unwrappedTotalTimes: [Double] {
        totalTimes ?? Array(repeating: 0, count: 4)
    }
    
    public var unwrappedBestTimes: [Double] {
        bestTimes ?? Array(repeating: 0, count: 4)
    }
}

extension TilePuzzleStats {
    
    func getTotal() -> Int {
        if var array = self.totals {
            return array.combine()
        }
        return 0
    }
    
    func updateTotals(save: TilePuzzleStats?, index: Int) {
        var array = Array(repeating: 0, count: 4)
        if let temp = save {
            array = temp.unwrappedTotals
        }
        array[index] += 1
        totals = array
    }
    
    func updateTotalMoves(save: TilePuzzleStats?, index: Int, moves: Int) {
        var array = Array(repeating: 0, count: 4)
        if let temp = save {
            array = temp.unwrappedTotalMoves
        }
        array[index] += moves
        totalMoves = array
    }
    
    func updateLowestMoves(save: TilePuzzleStats?, index: Int, moves: Int) {
        var array = Array(repeating: 0, count: 4)
        if let temp = save {
            array = temp.unwrappedLowestMoves
            if array[index] == 0 || moves < array[index] {
                array[index] = moves
            }
        } else {
            array[index] = moves
        }
        lowestMoves = array
    }
    
    func updateTotalTimes(save: TilePuzzleStats?, index: Int, time: Double) {
        var array: [Double] = Array(repeating: 0, count: 4)
        if let temp = save {
            array = temp.unwrappedTotalTimes
        }
        array[index] += time
        totalTimes = array
    }
    
    func updateBestTime(save: TilePuzzleStats?, index: Int, time: Double) {
        var array: [Double] = Array(repeating: 0, count: 4)
        if let temp = save {
            array = temp.unwrappedBestTimes
            if array[index] == 0 || time < array[index] {
                array[index] = time
            }
        } else {
            array[index] = time
        }
        bestTimes = array
    }
}

extension TilePuzzleStats : Identifiable {

}
