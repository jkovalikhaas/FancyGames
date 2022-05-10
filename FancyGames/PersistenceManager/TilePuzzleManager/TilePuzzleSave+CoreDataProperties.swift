//
//  TilePuzzleSave+CoreDataProperties.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 5/9/22.
//
//

import Foundation
import CoreData


extension TilePuzzleSave {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<TilePuzzleSave> {
        return NSFetchRequest<TilePuzzleSave>(entityName: "TilePuzzleSave")
    }

    @NSManaged public var complete: Bool
    @NSManaged public var moves: Int32
    @NSManaged public var time: Double
    @NSManaged public var size: Int32
    @NSManaged public var board: [Int]?
    @NSManaged public var initBoard: [Int]?
    @NSManaged public var name: String?
    @NSManaged public var category: String?

    public var unwrappedMoves: Int {
        Int(moves)
    }
    
    public var unwrappedSize: Int {
        Int(size)
    }
    
    public var unwrappedName: String {
        name ?? "0000"
    }
    
    public var unwrappedCategory: String {
        category ?? "Pets"
    }
    
    public var unwrappedBoard: [Int] {
        board ?? Array(repeating: 0, count: 9)
    }
    
    public var unwrappedInitBoard: [Int] {
        initBoard ?? Array(repeating: 0, count: 9)
    }
}

extension TilePuzzleSave : Identifiable {

}
