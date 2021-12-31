//
//  WordSearchSave+CoreDataProperties.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 12/30/21.
//
//

import Foundation
import CoreData


extension WordSearchSave {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<WordSearchSave> {
        return NSFetchRequest<WordSearchSave>(entityName: "WordSearchSave")
    }

    @NSManaged public var category: String?
    @NSManaged public var moves: Int32
    @NSManaged public var size: Int32
    @NSManaged public var subcategory: String?
    @NSManaged public var time: Double
    @NSManaged public var grid: String?
    @NSManaged public var complete: Bool
    @NSManaged public var words: NSSet?
    @NSManaged public var letters: NSSet?
    
    public var unwrappedCategory: String {
        category ?? "All"
    }

    public var unwrappedSubcategory: String {
        subcategory ?? "All"
    }
    
    public var unwrappedGrid: String {
        grid ?? ""
    }
    
    public var unwrappedMoves: Int {
        Int(moves)
    }
    
    public var unwrappedSize: Int {
        Int(size)
    }
    
    public var wordArray: [WordSave] {
        let set = words as? Set<WordSave> ?? []
        
        return set.sorted {
            $0.index < $1.index
        }
    }
    
    public var letterArray: [LetterSave] {
        let set = letters as? Set<LetterSave> ?? []
        
        return set.sorted {
            $0.index < $1.index
        }
    }
}

// MARK: Generated accessors for words
extension WordSearchSave {

    @objc(addWordsObject:)
    @NSManaged public func addToWords(_ value: WordSave)

    @objc(removeWordsObject:)
    @NSManaged public func removeFromWords(_ value: WordSave)

    @objc(addWords:)
    @NSManaged public func addToWords(_ values: NSSet)

    @objc(removeWords:)
    @NSManaged public func removeFromWords(_ values: NSSet)

    @objc(addLettersObject:)
    @NSManaged public func addToLetters(_ value: LetterSave)

    @objc(removeLettersObject:)
    @NSManaged public func removeFromLetters(_ value: LetterSave)

    @objc(addLetters:)
    @NSManaged public func addToLetters(_ values: NSSet)

    @objc(removeLetters:)
    @NSManaged public func removeFromLetters(_ values: NSSet)
}

extension WordSearchSave : Identifiable {

}
