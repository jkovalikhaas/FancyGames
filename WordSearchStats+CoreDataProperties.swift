//
//  WordSearchStats+CoreDataProperties.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 1/8/22.
//
//

import Foundation
import CoreData


extension WordSearchStats {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<WordSearchStats> {
        return NSFetchRequest<WordSearchStats>(entityName: "WordSearchStats")
    }

    @NSManaged public var wordsFound: String?
    @NSManaged public var bestTimes: [Double]?
    @NSManaged public var avgTimes: [Double]?
    @NSManaged public var avgMoves: [Int]?
    @NSManaged public var lowestMoves: [Int]?
    @NSManaged public var totals: [Int]?
    @NSManaged public var relationship: Stats?

}

extension WordSearchStats : Identifiable {

}
