//
//  WordCatalog+CoreDataProperties.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 2/12/22.
//
//

import Foundation
import CoreData
import SwiftUI


extension WordCatalog {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<WordCatalog> {
        return NSFetchRequest<WordCatalog>(entityName: "WordCatalog")
    }
    
    @NSManaged public var name: String?
    @NSManaged public var found: Int32
    @NSManaged public var type: String?
    @NSManaged public var category: String?
    @NSManaged public var base: String?
    @NSManaged public var length: Int32

    public var unwrappedFound: Int {
        Int(found)
    }
    
    public var unwrappedCategory: String {
        category ?? "All"
    }
    
    public var unwrappedName: String {
        name ?? ""
    }
    
    public var unwrappedType: String {
        type ?? "All"
    }
    
    public var unwrappedBase: String {
        base ?? ""
    }
    
    public var unwrappedLength: Int {
        Int(length)
    }
}

extension FetchedResults where Element == WordCatalog {
    func generateWords() -> [Word] {
        return self.map { word in
            return word.toWord()
        }
    }
    
    func uniqueFound() -> Int {
        return self.filter({ $0.found > 0 }).count
    }
    
    func totalFound() -> Int {
        var counter = 0
        self.forEach {
            counter += Int($0.found)
        }
        return counter
    }
    
    func printFound() {
        print(self.filter({ $0.found > 0 }).map({$0.name!}))
    }
}

extension WordCatalog {
    func toWord() -> Word {
        let cats = self.unwrappedCategory.components(separatedBy: ",")
        return Word(name: self.unwrappedName, base: self.unwrappedBase, type: self.unwrappedType,
                          category: cats, length: self.unwrappedLength, totalFound: self.unwrappedFound)
    }
}

extension WordCatalog : Identifiable {

}
