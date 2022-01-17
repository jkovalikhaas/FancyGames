//
//  Stats+CoreDataProperties.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 1/8/22.
//
//

import Foundation
import CoreData


extension Stats {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Stats> {
        return NSFetchRequest<Stats>(entityName: "Stats")
    }

    @NSManaged public var wsStats: WordSearchStats?

}

extension Stats : Identifiable {

}
