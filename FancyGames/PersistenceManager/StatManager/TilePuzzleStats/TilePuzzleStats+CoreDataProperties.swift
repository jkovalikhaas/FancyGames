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

}

extension TilePuzzleStats : Identifiable {

}
