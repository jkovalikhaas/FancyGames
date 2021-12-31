//
//  LetterSave+CoreDataProperties.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 12/30/21.
//
//

import Foundation
import CoreData


extension LetterSave {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<LetterSave> {
        return NSFetchRequest<LetterSave>(entityName: "LetterSave")
    }

    @NSManaged public var letter: String?
    @NSManaged public var word: Int32
    @NSManaged public var index: Int32
    @NSManaged public var found: Bool
    @NSManaged public var grid: WordSearchSave?

    public var unwrapedLetter: String {
        letter ?? ""
    }
    
    public var unwrappedWord: Int {
        Int(word)
    }
    
    public var unwrappedIndex: Int {
        Int(index)
    }
}

extension LetterSave : Identifiable {

}
