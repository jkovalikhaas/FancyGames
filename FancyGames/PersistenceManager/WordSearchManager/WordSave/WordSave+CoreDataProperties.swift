//
//  WordSave+CoreDataProperties.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 12/30/21.
//
//

import Foundation
import CoreData


extension WordSave {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<WordSave> {
        return NSFetchRequest<WordSave>(entityName: "WordSave")
    }

    @NSManaged public var found: Bool
    @NSManaged public var word: String?
    @NSManaged public var index: Int32
    @NSManaged public var base: String?
    @NSManaged public var list: WordSearchSave?
    
    public var unwrappedWord: String {
        word ?? ""
    }
    
    public var unwrappedBase: String {
        base ?? ""
    }
    
    public var unwrappedIndex: Int {
        Int(index)
    }
    
    public var count: Int {
        unwrappedBase.count
    }
}

extension WordSave : Identifiable {

}
